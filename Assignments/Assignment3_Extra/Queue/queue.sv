module queue_test();

    int j = 1;
    int q[$] = {0, 2, 5};
    initial begin
        $display("q = %p ",q);
        q.insert(1,j);
        $display("q = %p ",q);
        q.delete(1);
        $display("q = %p ",q);
        q.push_front(7);
        $display("q = %p ",q);
        q.push_back(9);
        $display("q = %p ",q);
        j = q.pop_back();
        $display("q = %p j = %0d", q, j);
        j = q.pop_front();
        $display("q = %p j = %0d", q, j);
        q.reverse();
        $display("q (reversed) = %p",q);
        q.sort();
        $display("q (sorted) = %p",q);
        q.rsort();
        $display("q (reverse sorted) = %p",q);
        q.shuffle();
        $display("q (shuffled) = %p",q);
        $stop;
    end

endmodule 