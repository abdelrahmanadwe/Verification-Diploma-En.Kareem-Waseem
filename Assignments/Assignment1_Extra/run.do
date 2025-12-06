vlib work
vlog dff.v dff_t1_tb.sv dff_t2_tb.sv +cover -covercells

# 1. Setup Variables
set test_case "all"
set action "debug" 

# Check first argument (Test Selection: 1, 2, or all)
if {$argc > 0} {
    set test_case $1
}

# Check second argument (Action: report)
if {$argc > 1} {
    set action $2
}

# --- Test 1 ---
if {$test_case == "1" || $test_case == "all"} {
    echo "Running Test 1..."
    vsim -voptargs=+acc work.dff_t1_tb -cover
    add wave *
    
    run -all
    
    # بنحفظ فوري عشان لو مخرجناش الداتا تكون موجودة برضه
    coverage save dff_t1_tb.ucdb -du dff
    
    # لو اخترت all لازم يقفل الاولاني عشان يفتح التاني
    # أو لو انت طالب ريبورت هيقفل عشان يخلص
    if {$test_case == "all" || $action == "report"} {
        quit -sim
    }
}

# --- Test 2 ---
if {$test_case == "2" || $test_case == "all"} {
    echo "Running Test 2..."
    vsim -voptargs=+acc work.dff_t2_tb -cover
    add wave *
    
    run -all
    
    coverage save dff_t2_tb.ucdb -du dff

    # هنا بقى بنقفل بس لو اليوزر طلب "report"
    if {$action == "report"} {
        quit -sim
    }
}

# --- Merge & Report Step ---
# دي هتشتغل بس لو انت كاتب report
if {$action == "report"} {
    echo "Generating Final Report..."
    
    # لو كنا مشغلين all ندمج الاتنين، لو واحد بس نستخدمه هو
    if {$test_case == "all"} {
        vcover merge dff_merged.ucdb dff_t1_tb.ucdb dff_t2_tb.ucdb -du dff
        vcover report dff_merged.ucdb -details -all -output coverage_rpt.txt
    } elseif {$test_case == "1"} {
        vcover report dff_t1_tb.ucdb -details -all -output coverage_rpt1.txt
    } elseif {$test_case == "2"} {
        vcover report dff_t2_tb.ucdb -details -all -output coverage_rpt2.txt
    }
    
    echo "Done. Report generated."
}