#!/usr/bin/env python3
"""h224: print sqlite table names and row counts (no text/message columns).

Usage: python3 h224inv.py <db> [<db> ...]
"""
import sqlite3
import sys

for p in sys.argv[1:]:
    try:
        c = sqlite3.connect("file:%s?mode=ro" % p, uri=True)
        tables = [r[0] for r in c.execute(
            "select name from sqlite_master where type='table' order by name")]
        bits = []
        for t in tables:
            try:
                n = c.execute('select count(*) from "%s"' % t).fetchone()[0]
            except Exception:
                n = "e"
            bits.append("%s:%s" % (t, n))
        print(p.split("/")[-1] + "[" + ",".join(bits)[:200] + "]")
        c.close()
    except Exception as e:
        print(p.split("/")[-1] + " ERR " + str(e)[:60])
