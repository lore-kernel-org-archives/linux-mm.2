Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4991606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ghl/eFJ3
Received: by kanga.kvack.org (Postfix)
	id B910D6B05B2; Wed,  9 Dec 2026 12:49:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B69B16B05B3; Wed,  9 Dec 2026 12:49:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A57836B05B7; Wed,  9 Dec 2026 12:49:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 640436B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:49:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 757FD1A048F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:49:57 +0000 (UTC)
X-FDA: 85525182834.13.4B98513
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf26.hostedemail.com (Postfix) with ESMTP id 97799140014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:49:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Ghl/eFJ3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796838595;
	b=QmKYB8f4lgxK8BYChm+HumbBmwahm9wA3y/ZI+DnRf7A1KbMgohFxyDzJPasz+7xmvbwah
	3Hd6r2BABPUz7Q0HxqQZjJWgC4fvfvGnM1PPIHBu30fDRJiP7iO7K11RgmIfJfVz9+HywP
	b3VGZpONaxYXR0a4ixhQUw1G8PLun/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796838595;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=daGzk1LowdJjiMhIh0GlxR5i95h+qPH24hkA3DBEFRc=;
	b=h1HAVx2/3QeqK1cSc34ouBKM08q36l8iAR8uOsvZNFv72LBD1KkHIoYxL/kT68sJbwC0B6
	b+E9iEeBh0r7TYwEtCOuENYBj03NPB/+Nt102WnQ9HxJCFUlrBjTN7o3jQgrWaH+DzoTdV
	OmIDu+w/bwQRWw4hto7wCse7bR9GYFM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Ghl/eFJ3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so3800325ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838594; x=1797443394; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=daGzk1LowdJjiMhIh0GlxR5i95h+qPH24hkA3DBEFRc=;
        b=Ghl/eFJ3lcOmWueI31YUiEPdG+LRnvdEQdHx8QfyVNJ+R3o2EX8Ss1R3IDN+aOBkZk
         9HxcGbZUqb8ffTi8P/vc2zhVm+y8eUnwk1ZWdG6p6M5x9695SO723MXoBdDZ6oZhI6R3
         5kbZCJ+0epsuL8xeukIs6XDnGcr6pUJgGaKPrUi5SRSpmVPjopubbSgaOHXNUg5vfAfC
         okApoVJqyhPGzM+mwZHtzXUHFzxXvSQ2TrRNAqrj0kOwk9/X7JESOqKIKEBrurSEc+W6
         D3L0WQUHb6LvD04IiTJrEzgTogbM42ltnFnfmfjxoEPUiXjwcU9m0LU+cytCttyuzwMW
         Kx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838594; x=1797443394;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=daGzk1LowdJjiMhIh0GlxR5i95h+qPH24hkA3DBEFRc=;
        b=0JOOHfRXf1p4StY4F/r/SMtvCXqIvpsHJpp+3DwME2KcfH6Ukxg/pK4wPLkTlmTgkG
         h9RVnWVeGcDfzNIw5d+ASNU39zdwsruF3fEiDJfekDs5dzAxqzvYHeNKYcLHqvR4bCp3
         fibAWC1Kf/0SNBc6OnTNvDpRdIR+UB1jZxIIPEMJX6bA/dM7LL4EQ9XAzP2exSDJsjr4
         mcOpnfLaA2G2P+x25bm8e4X2JhG6RyWokgVUeLI69BzQZ95KPBb/w5m+Ng6FDUte8IUK
         mdoEeXa3tZE7WxE9s7Kg7OhcwM1ybhLGZfer1UrfveNP3bMQAbzeSEvNdW45wlbH7ufV
         SUYg==
X-Forwarded-Encrypted: i=1; AL+hErFFKwqF+XyT0e2Zj1Kc0db9nIcW76foUij/rfS6tRaZPPA2DB1TRWnytbFr27EL1iYNXuav6FIkNw==@kvack.org
X-Gm-Message-State: AB4q+uFED8xgH+jXkjjKG3uSmKQbmaHcg0mkRNjy/hjfTWmejD4yoygJ
	BNGgEtGsm2t1PmV7g58cwtVIYCZg6NJIyEW//6JwUnWMll2/91N4fKbm
X-Gm-Gg: AZFdTZd21xfM8yJ7d/PQNBrZOP5xyu+ZlxqK0gV+vPFrbpn89uRDYy+dyQpISpdkc7p
	w+jo7uCq1oM8TN66vdzeySw4BXoV5M38k6bu54cBruJ7xV4RAgALvQTXO7De/UlJPJHHWsxOfBt
	nBSCrpM5grbpg9M/gjry7DOd5k47cuo2t+r7UT4jY+31zR4YyET3Q0EJFnRDDz3h8q7fbsp7IXz
	lDMdf8BNly5Iy6Gx1vuS9ZYPovKldijR8pqHcj02XOShbzfhxXeQtR0NRmIb9Kq+YfBmeKW4Tdq
	69zUu0MufEGasrRaWSa/soGrdxh5W8HtWqzaw8sYpl+BYP7ZrPNq0mxSRnr0RTiC/0k9sAp6D2k
	2IchZ1yw/TYSYxF00mFBNDu2xdiUAHGWwzgAldU4wIhNc4lJ0+pzVZrStnqouh4F5abxCdH5wV4
	B0P5LqR2RiG5Q3jZp2hv9lklu0hAiZ35wDXa3YzzKqLXFIsp2wyNvXSYI+q6GweIhZnu9UXGh53
	8MwArR2CzyxmfYs0FmQLLfoZPOv9nMehr+Kd750m7vc7xMlsBHahKByMscar+NplKD2vPMgG24+
	YWw0PNJMfl+43IKNlIGlWw20Lqh4UP0EeHLHeCpH5kickUN/At62c6zl0Si/mnAyYmvoXxucLJb
	AMdS2kM1wS8GDGZfgxIGtyYxO+1RxfY75N4Xibx33CLjq1boPAa75BW5eVcnMN3M=
X-Received: by 2002:a17:903:1845:b0:2f1:950d:f7ee with SMTP id d9443c01a7336-2f42c33e66fmr34362925ad.2.1796838594090;
        Wed, 09 Dec 2026 09:49:54 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c6097sm22115765ad.40.2026.12.09.09.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:49:53 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 04:46:15 +1100
Subject: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33O0Q6CIBQG4FdpXEcBKriueo/WBeARaYoNlNWc7
 55Ym120Lv+z/3z7JxTAWwjotJuQh2iD7d0Ssv0O6UY6A9hWS0aMME4p47gZDQytwh5CxJU3Dmv
 Bhah5XZZ5hZa/u4faPlbzcn3nMKob6CFBqaFkAKy8dLpJpw953MhUSMXGhqH3z3VdpAn8NyRST
 HGWF5IDCE1KfTadtO1B9x1KQyLbBEaKXwJbBElIxkqiBFD5Lczz/AIogFcGLwEAAA==
X-Change-ID: 20261126-hugetlb-resv-drgn-c7677f6f884d
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, linux-mm@kvack.org, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-kernel@vger.kernel.org, Omar Sandoval <osandov@osandov.com>, 
 ye.liu@linux.dev, linux-debuggers@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 97799140014
X-Stat-Signature: cmidx8754h6qeixkigi9c1wswcw1h3as
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796838595-89261
X-HE-Meta: U2FsdGVkX1/lYHI9K735mvVNJ2iza7KL7pMjUb8aAZUCEBOTaalo1eG2mjbCUM2LsOTAMvAWeybZe5wPzH4tXMVi9GvGn6judy0+HXzhVSAgNLiTQ22Pfoh3HPe0V11bBYamTgbwVLJ4ViQIqzAGhhpf6M8yUCDJ/S/zhzJXHBDLDSQf2sB5zLcrGlW//D6ZDEFNjTP30oKIL2B4szjoU398EHtKA1cHwv3Ly9jL2FYCu8/1XGC2l0MhQIv4+nUMFtR4r7t/nE+uRfDnnLD4lroPUccZNZSBXznK65NhGu9Y0+u9VhYtBrx6DKywnzDsd36ip5b3FIfi13dwV43UBLzCV9SFc/DltxHtzE0Jei84AQSoOMMVrjqf/cU+DNzELQwAG7/ueqLOVHHliGYczXk1A6zvLmXH9vZEybzuLAgri/cAnng7R6ZYtnxg0zCSnG7z4vWohZfMosv4snBBJmXGJFhAVea0pm7aa7viHA88aaoQIx09pFsV+ngSpoBgwnrGC7ooDHSiTdIMGrRFo/vymi0W6cbsUKoM7YnybfU/3iIHFclIxT7W10U/tAU+5AlgGoziJeWiwRArelEc8TD+6FZ4ARhcB1jaqIr78VGClsfotR/1pxAPldIVwVTMPEZlxURnmjCi82Yhn4zSqyG8YwPNoJcwMuSKlCPOwR1xx+dWDTeQtgBy6gU0KC0IWQIZVTlE6v7TREANK4V5fw5fVPlhzfe6gD1nCIzliv/apA++adotYyLjZZ6urdz6xOMeFzogoQaBhjcWBiudEM0lbuCLGdh5LJs0kLoxfq9lqjDdSi5yBzcjJvtFn5Epu/UbibBhz7SEvYg9zUTgY/m42TkF7ROsSmkGuSS5dl3WYJYezO8o7PHz89Inyx5I34/M/3Z4h6ylS1sbQ4k7bI82oZwK7W1/fIqKq+iLxmfEnpANbz21dQE9hFs3gWn+S9Spi+cyTPSUgicrbS5
 HslffE0j
 I/bp+9wMBDYAYNX/7roCpI7POFEz8lTBugp4RMx0d3nFzgY+AwyAmNxjIdH5L0VvRbGuEiG50k2GrRMZ7Qycr8Y9fvm90MrnR/Fcf9E19GyuEaI5BxGlu/ZkiSJpZOBo7Q5i3G9Vv9M3DaINNAFW0mSIry3PP6/9jB33Dm0nyNkHgNw/YhAuF+id/yytQPcMRNOwGVKTNpMNvZJ3c/njP+/KL4vslcPaT658de95XaXlYMrLSUWjkShs8s+Q9zRJyE1fQ+5RZqD8IfVBljObeC0SyQdonZCRqvXv+2G+4uuKGAxhcUY5ZcCTaLVGWY720ntH+ZBaryDwmPfuLQg4jhD5aU11yZqonn8OaV0ghFZPQ2EJXEECoVwkt8i0AYbBFcb8iHJCf4rz2nVj8lRoJ63y37qfPWIhsZTpB3qph5EDEMckfmzN9bKJWnYwjrzr0l4rynyx7vnYwvBXnaHLbquUDSYsnDanFdXHHdAeMU4gXdmCLYka3wbYq8p9beBYRo7rAXhkrxGgg84nEn0S/WHpHAW3tfSL7nBviWFKJyPaEs/QBSOHuDrEoNwO6i7iOOaFnR3ehugg+mwStuV9xK78bi7/aUaa/hIKu8wXO41vEV81bTVzBIOXgYTW5SgiZqabgNI2T6EikZvh1gxGmnMNetyDEMAO/ffNq4wCn3OE7aumqses4LH35j6Oqksi1ZGbVFynDGRcdVq7agXynw7kUgCMNoX139jeBwW6kRB2kyCuMXaT190UbhGGF7Ua57pQad83mbfneIj8/jvnfEbFp1vTrRXoBu4d4UYLUaQEEbt91/72Dncqrg1fPG/02jPrTEoKI+ZT0GbwijRePFTTM6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a drgn script, show_hugetlb_resv.py, to show where HugeTLB
reservations are held in a live kernel or vmcore.

HugePages_Rsvd in /proc/meminfo only reports the global reservation
count for the default huge page size. It cannot show which files,
private mappings or hugetlbfs mounts hold those reservations, or whether
a subpool is below its minimum.

The script walks those objects per huge page size, compares their
reservations with resv_huge_pages, and checks subpool minima separately.
It reads internal hugetlb and hugetlbfs structures, so keeping it in
tools/mm/ lets it be updated alongside them.

Find private mappings through the hugetlbfs inode's i_mmap tree so the
scan skips unrelated VMAs. Probe the target kernel layout for dentry
aliases, VMA flag bits, reservation maps and subpool pointers so the
same script can read older vmcores.

Usage:

  drgn -c vmcore -s vmlinux tools/mm/show_hugetlb_resv.py [--json]
  drgn -k tools/mm/show_hugetlb_resv.py [--json]

Output from a vmcore taken before commit e4949a80f3b0 ("mm/hugetlb: fix
subpool minimum reservation rollback"). All three reserved pages are
attributed, but the mount is one page below its four-page minimum:

  source=dump status=mismatch (counts in huge pages)

  2048 KiB: nr_huge_pages=4 free_huge_pages=4 resv_huge_pages=3
    inode_resv=3 private_resv=0 mounted_resv=0
    attributed=3 unattributed=+0 resv_floor=4 floor_shortfall=1
    sb=0xff11000004000000 path='/huge' min_hpages=4 rsv_hpages=0
      min_shortfall=1 used_hpages=3
      ino=191 name='a' resv_map_pages=3 instantiated=0 outstanding=3

With the fix applied, the same test leaves rsv_hpages=1 and no
min_shortfall.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
As suggested by Sashiko, v3 finds private reservation owners by walking
each hugetlbfs inode's i_mmap tree and reads file names through
d_u.d_alias on older kernels.

Tested with drgn 0.3.0 on x86-64 QEMU vmcores from 5.14 through
7.4-rc1+ and live (-k) on a 7.4-rc1+ guest. GPT-6.2 Astra assisted
with the testing.

Looking forward to your comments.

Previous version
https://lore.kernel.org/r/20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com
---
 MAINTAINERS                   |   5 +
 tools/mm/show_hugetlb_resv.py | 513 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 518 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5c06967640fd..ca997da3210c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12353,6 +12353,11 @@ F:	drivers/power/supply/huawei-gaokun-battery.c
 F:	drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
 F:	include/linux/platform_data/huawei-gaokun-ec.h
 
+HUGETLB RESERVATION DEBUG SCRIPT
+M:	Aveline Noir <jm5905938@gmail.com>
+S:	Maintained
+F:	tools/mm/show_hugetlb_resv.py
+
 HUGETLB SUBSYSTEM
 M:	Muchun Song <muchun.song@linux.dev>
 M:	Oscar Salvador <osalvador@suse.de>
diff --git a/tools/mm/show_hugetlb_resv.py b/tools/mm/show_hugetlb_resv.py
new file mode 100755
index 000000000000..a293cff2b670
--- /dev/null
+++ b/tools/mm/show_hugetlb_resv.py
@@ -0,0 +1,513 @@
+#!/usr/bin/env drgn
+# SPDX-License-Identifier: GPL-2.0-only
+"""Show where HugeTLB reservations are held, per huge page size.
+
+For each huge page size, compares resv_huge_pages against hugetlbfs
+inodes, private owner VMAs and unused subpool reserves. Per-mount
+shortfall checks require both size and min_size. TGID and comm come
+from one task using the private mapping's mm.
+
+Exit status: 0 ok, 1 mismatch, 2 incomplete scan.
+"""
+
+import argparse
+from collections import defaultdict
+from contextlib import contextmanager
+import json
+import stat
+import sys
+
+from drgn import Object, ObjectNotFoundError, ProgramFlags, cast, container_of
+from drgn.helpers.linux.fs import mount_dst, super_block_for_each_mount
+from drgn.helpers.linux.hugetlb import for_each_hstate, huge_page_size
+from drgn.helpers.linux.list import (
+    hlist_for_each_entry,
+    validate_list_for_each_entry,
+)
+from drgn.helpers.linux.pid import for_each_task
+from drgn.helpers.linux.rbtree import rbtree_preorder_for_each_entry
+
+# Preprocessor macros in mm/hugetlb.c.
+HPAGE_RESV_OWNER = 1
+HPAGE_RESV_MASK = 3
+
+
+def error_text(err):
+    return f"{type(err).__name__}: {err}"
+
+
+@contextmanager
+def record_errors(issues, what):
+    try:
+        yield
+    except Exception as err:
+        issues.append(f"{what}: {error_text(err)}")
+
+
+def file_regions(resv_map):
+    if resv_map.adds_in_progress:
+        raise ValueError("resv_map update in progress")
+    head = resv_map.regions.address_of_()
+    for entry in validate_list_for_each_entry("struct file_region", head,
+                                              "link"):
+        rg = entry[0].read_()
+        yield int(rg.member_("from")), int(rg.to)
+
+
+def read_inode(inode, hpage_size, legacy_map_member, alias_member):
+    if legacy_map_member is None:
+        info = container_of(inode, "struct hugetlbfs_inode_info", "vfs_inode")
+        resv_map = info.resv_map.read_()
+    else:
+        slot = inode.i_data.member_(legacy_map_member)
+        resv_map = cast("struct resv_map *", slot).read_()
+    resv_map_pages = sum(
+        to_idx - from_idx
+        for from_idx, to_idx in file_regions(resv_map)
+    )
+    instantiated = int(inode.i_blocks) * 512 // hpage_size
+    # Internal SysV shm and memfd inodes still carry a dentry name here.
+    name = None
+    try:
+        alias = inode.i_dentry.first.read_()
+        if alias:
+            dentry = container_of(alias, "struct dentry", alias_member)
+            raw = dentry.d_name.name.string_()
+            name = raw.decode("utf-8", "backslashreplace")
+    except Exception:
+        pass
+    res = {
+        "inode": int(inode),
+        "ino": int(inode.i_ino),
+        "name": name,
+        "resv_map_pages": resv_map_pages,
+        "instantiated": instantiated,
+        "outstanding": resv_map_pages - instantiated,
+    }
+    if instantiated > resv_map_pages:
+        res["outstanding"] = None
+        res["excess"] = instantiated - resv_map_pages
+    return res
+
+
+def subpool_limits(spool):
+    min_hpages = rsv_hpages = 0
+    max_hpages = used_hpages = min_shortfall = None
+    if spool is not None:
+        if spool.min_hpages != -1:
+            min_hpages = int(spool.min_hpages)
+            rsv_hpages = int(spool.rsv_hpages)
+        if spool.max_hpages != -1:
+            max_hpages = int(spool.max_hpages)
+            used_hpages = int(spool.used_hpages)
+            min_shortfall = max(0, min_hpages - used_hpages - rsv_hpages)
+    return {
+        "min_hpages": min_hpages,
+        "rsv_hpages": rsv_hpages,
+        "max_hpages": max_hpages,
+        "used_hpages": used_hpages,
+        "min_shortfall": min_shortfall,
+    }
+
+
+def init_ns_mount_path(sb):
+    try:
+        init_ns = sb.prog_["init_task"].nsproxy.mnt_ns.read_()
+        for mnt in super_block_for_each_mount(sb):
+            if mnt.mnt_ns == init_ns:
+                return mount_dst(mnt).decode("utf-8", "backslashreplace")
+    except Exception as err:
+        print(f"warning: mount path for sb {int(sb):#x}: {error_text(err)}",
+              file=sys.stderr)
+    return None
+
+
+def collect_superblock(sb, sbi, legacy_map_member, alias_member,
+                       mounted_spools, mapped_inodes, issues):
+    spool_ptr = sbi.spool.read_()
+    mounted_spools.add(int(spool_ptr))
+    limits = subpool_limits(spool_ptr[0].read_() if spool_ptr else None)
+    h = sbi.hstate.read_()
+    hpage_size = int(huge_page_size(h))
+    # The list walker can yield an inode twice before it detects a cycle.
+    inodes = {}
+    with record_errors(issues, f"sb {int(sb):#x} inode list"):
+        head = sb.s_inodes.address_of_()
+        for inode in validate_list_for_each_entry("struct inode", head,
+                                                  "i_sb_list"):
+            with record_errors(issues, f"inode {int(inode):#x}"):
+                if not stat.S_ISREG(int(inode.i_mode)):
+                    continue
+                with record_errors(issues, f"inode {int(inode):#x} i_mmap"):
+                    tree = inode.i_mapping.i_mmap
+                    # Older kernels use rb_root instead of rb_root_cached.
+                    root = getattr(tree, "rb_root", tree)
+                    if root.rb_node:
+                        mapped_inodes[int(inode)] = (inode, h, root.address_of_())
+                inodes[int(inode)] = read_inode(inode, hpage_size,
+                                                legacy_map_member, alias_member)
+    return int(h), {
+        "sb": int(sb),
+        "path": init_ns_mount_path(sb),
+        **limits,
+        "inodes": list(inodes.values()),
+    }
+
+
+def hugetlbfs_superblocks(prog, mounted_spools, mapped_inodes, issues):
+    by_hstate = defaultdict(list)
+    with record_errors(issues, "hugetlbfs superblocks"):
+        head = prog["hugetlbfs_fs_type"].fs_supers.address_of_()
+        legacy_map_member = None
+        # Compatibility with kernels storing the map in inode.i_data.
+        if not prog.type("struct hugetlbfs_inode_info").has_member("resv_map"):
+            mapping_type = prog.type("struct address_space")
+            if mapping_type.has_member("i_private_data"):
+                legacy_map_member = "i_private_data"
+            else:
+                legacy_map_member = "private_data"
+        # d_alias was in a named union on older kernels.
+        alias_member = "d_alias"
+        try:
+            if not prog.type("struct dentry").has_member("d_alias"):
+                alias_member = "d_u.d_alias"
+        except LookupError:
+            pass  # Inode names are optional.
+        seen = set()
+        for sb in hlist_for_each_entry("struct super_block", head,
+                                       "s_instances"):
+            addr = int(sb)
+            if addr in seen:
+                raise ValueError(f"duplicate superblock {addr:#x} in fs_supers")
+            seen.add(addr)
+            with record_errors(issues, f"sb {addr:#x}"):
+                sbi = cast("struct hugetlbfs_sb_info *", sb.s_fs_info.read_())
+                if not sbi:
+                    continue
+                hstate_addr, sb_info = collect_superblock(
+                    sb, sbi, legacy_map_member, alias_member, mounted_spools,
+                    mapped_inodes, issues)
+                by_hstate[hstate_addr].append(sb_info)
+    return by_hstate
+
+
+def owner_vmas(inode, h, root, vm_hugetlb, vm_mayshare):
+    order = int(h.order)
+    hpage_size = int(huge_page_size(h))
+    seen = set()
+    # Visit each node before its children so a cycle is caught on entry.
+    for vma in rbtree_preorder_for_each_entry("struct vm_area_struct", root,
+                                              "shared.rb"):
+        addr = int(vma)
+        if addr in seen:
+            raise ValueError("duplicate VMA in i_mmap")
+        seen.add(addr)
+        flags = int(vma.vm_flags)
+        if not flags & vm_hugetlb or flags & vm_mayshare:
+            continue
+        # Fork clears the child's copy of the pointer; the parent stays owner.
+        tagged = int(vma.vm_private_data)
+        if not tagged & HPAGE_RESV_OWNER:
+            continue
+        if vma.vm_file.f_mapping != inode.i_mapping:
+            raise ValueError("VMA file mapping changed")
+        resv_map_addr = tagged & ~HPAGE_RESV_MASK
+        vm_start, vm_end = int(vma.vm_start), int(vma.vm_end)
+        # Half-open [from_index, to_index) in huge-page offsets.
+        from_index = int(vma.vm_pgoff) >> order
+        vma_pages = (vm_end - vm_start) // hpage_size
+        yield {
+            "tgid": None,
+            "comm": None,
+            "mm": int(vma.vm_mm),
+            "vm_start": vm_start,
+            "vm_end": vm_end,
+            "inode": int(inode),
+            "sb": int(inode.i_sb),
+            "resv_map": resv_map_addr,
+            "from_index": from_index,
+            "to_index": from_index + vma_pages,
+            "vma_pages": vma_pages,
+        }
+
+
+def vma_flag_mask(prog, bit_name, legacy_mask):
+    try:
+        bit = prog.constant(bit_name)
+    except ObjectNotFoundError:
+        # Compatibility with older kernels that define these flags as C macros.
+        return legacy_mask
+    return 1 << int(bit)
+
+
+def identify_tasks(prog, vmas_by_hstate):
+    # A private mapping can outlive the last task using its mm.
+    pending = defaultdict(list)
+    for mappings in vmas_by_hstate.values():
+        for vma in mappings:
+            pending[vma["mm"]].append(vma)
+    if not pending:
+        return
+    warnings = []
+    with record_errors(warnings, "private tasks"):
+        for task in for_each_task(prog):
+            with record_errors(warnings, f"task {int(task):#x}"):
+                mm = int(task.mm)
+                if mm in pending:
+                    tgid = int(task.tgid)
+                    comm = task.comm.string_().decode(errors="replace")
+                    for vma in pending.pop(mm):
+                        vma.update(tgid=tgid, comm=comm)
+                    if not pending:
+                        break
+    for warning in warnings:
+        print(f"warning: {warning}", file=sys.stderr)
+
+
+def private_mappings(prog, mapped_inodes, issues):
+    by_resv_map, vmas_by_hstate = defaultdict(list), defaultdict(list)
+    with record_errors(issues, "private mappings"):
+        vm_hugetlb = vma_flag_mask(prog, "VMA_HUGETLB_BIT", 0x00400000)
+        vm_mayshare = vma_flag_mask(prog, "VMA_MAYSHARE_BIT", 0x00000080)
+        for inode, h, root in mapped_inodes.values():
+            with record_errors(issues, f"inode {int(inode):#x} i_mmap"):
+                mappings = list(owner_vmas(inode, h, root, vm_hugetlb,
+                                           vm_mayshare))
+                for vma in mappings:
+                    by_resv_map[vma["resv_map"]].append((int(h), vma))
+    # Split VMAs can share a resv_map. Count only the entries in each VMA.
+    for resv_map_addr, entries in by_resv_map.items():
+        with record_errors(issues, f"private resv_map {resv_map_addr:#x}"):
+            # During mremap() the old and new VMA can both own one reservation.
+            # Check the whole map before attributing any of its pages.
+            if len(entries) > 1:
+                previous_end = 0
+                for start, end in sorted((v["from_index"], v["to_index"])
+                                         for _, v in entries):
+                    if start < previous_end:
+                        raise ValueError("overlapping owner VMA file offsets")
+                    previous_end = end
+            resv_map = Object(prog, "struct resv_map *", value=resv_map_addr)
+            ranges = list(file_regions(resv_map))
+            for hstate_addr, vma in entries:
+                from_idx, to_idx = vma["from_index"], vma["to_index"]
+                consumed = sum(
+                    max(0, min(to_idx, end_idx) - max(from_idx, start_idx))
+                    for start_idx, end_idx in ranges
+                )
+                vma["consumed"] = consumed
+                vma["outstanding"] = vma["vma_pages"] - consumed
+                vmas_by_hstate[hstate_addr].append(vma)
+    identify_tasks(prog, vmas_by_hstate)
+    return vmas_by_hstate
+
+
+def detached_subpools(prog, hstate_addr, mounted_spools, issues):
+    found = []
+    seen = mounted_spools | {0}
+    with record_errors(issues, f"hstate {hstate_addr:#x} active folios"):
+        entry_type = "struct folio"
+        tail = None
+        try:
+            folio_type = prog.type(entry_type)
+        except LookupError:
+            folio_type = None
+        if folio_type is None or not folio_type.has_member("_hugetlb_subpool"):
+            # Compatibility with kernels storing the subpool in a tail page.
+            entry_type = "struct page"
+            tail = int(prog.constant("SUBPAGE_INDEX_SUBPOOL"))
+
+        h = Object(prog, "struct hstate *", value=hstate_addr)
+        head = h.hugepage_activelist.address_of_()
+        for entry in validate_list_for_each_entry(entry_type, head, "lru"):
+            try:
+                if tail is None:
+                    spool_ptr = int(entry._hugetlb_subpool)
+                else:
+                    spool_ptr = int(entry[tail].private)
+                if spool_ptr in seen:
+                    continue
+                seen.add(spool_ptr)
+                spool = Object(prog, "struct hugepage_subpool *",
+                               value=spool_ptr)[0].read_()
+                if spool.count == 0 and spool.min_hpages != -1:
+                    found.append({
+                        "subpool": spool_ptr,
+                        "folio": int(entry),
+                        **subpool_limits(spool),
+                    })
+            except Exception as err:
+                issues.append(f"folio {int(entry):#x}: {error_text(err)}")
+    return found
+
+
+def read_hstate_counters(prog):
+    counters = {}
+    for h in for_each_hstate(prog):
+        counters[int(h)] = {
+            "hstate": int(h),
+            "size_kib": int(huge_page_size(h)) // 1024,
+            "nr_huge_pages": int(h.nr_huge_pages),
+            "free_huge_pages": int(h.free_huge_pages),
+            "resv_huge_pages": int(h.resv_huge_pages),
+        }
+    return counters
+
+
+def reconcile_hstate(prog, hstate_addr, counters, superblocks, mappings,
+                     mounted_spools, issues):
+    inodes = [inode for sb in superblocks for inode in sb["inodes"]]
+    inode_resv = sum(inode["outstanding"] or 0 for inode in inodes)
+    private_resv = sum(vma["outstanding"] for vma in mappings)
+    mounted_resv = sum(sb["rsv_hpages"] for sb in superblocks)
+
+    active = counters["nr_huge_pages"] - counters["free_huge_pages"]
+    detached = []
+    # Pinned folios can keep a subpool alive after unmount.
+    if active > 0:
+        detached = detached_subpools(prog, hstate_addr, mounted_spools, issues)
+    detached_resv = sum(sp["rsv_hpages"] for sp in detached)
+    attributed = inode_resv + private_resv + mounted_resv + detached_resv
+    unattributed = counters["resv_huge_pages"] - attributed
+
+    subpools = superblocks + detached
+    # Lower bound: assume every in-use page counts toward a subpool minimum.
+    resv_floor = max(0, sum(sp["min_hpages"] for sp in subpools) - active)
+    floor_shortfall = max(0, resv_floor - counters["resv_huge_pages"])
+
+    result = {
+        **counters,
+        "inode_resv": inode_resv,
+        "private_resv": private_resv,
+        "mounted_resv": mounted_resv,
+    }
+    if detached:
+        result["detached_resv"] = detached_resv
+    result.update({
+        "attributed": attributed,
+        "unattributed": unattributed,
+        "resv_floor": resv_floor,
+        "floor_shortfall": floor_shortfall,
+        "superblocks": superblocks,
+        "private_mappings": mappings,
+    })
+    if detached:
+        result["detached_subpools"] = detached
+
+    mismatch = (unattributed != 0 or floor_shortfall > 0
+                or any(sp["min_shortfall"] for sp in subpools)
+                or any("excess" in inode for inode in inodes))
+    return result, mismatch
+
+
+def collect(prog):
+    live = bool(prog.flags & ProgramFlags.IS_LIVE)
+    issues, results = [], []
+    counters = {}
+    with record_errors(issues, "hstates"):
+        counters = read_hstate_counters(prog)
+    mounted_spools = set()
+    mismatch = False
+    if counters:
+        mapped_inodes = {}
+        superblocks = hugetlbfs_superblocks(prog, mounted_spools, mapped_inodes,
+                                            issues)
+        private = private_mappings(prog, mapped_inodes, issues)
+        for hstate_addr, state in sorted(counters.items(),
+                                         key=lambda item: item[1]["size_kib"]):
+            result, has_diff = reconcile_hstate(prog, hstate_addr, state,
+                                                superblocks[hstate_addr],
+                                                private[hstate_addr],
+                                                mounted_spools, issues)
+            results.append(result)
+            mismatch |= has_diff
+        if live:
+            with record_errors(issues, "hstates recheck"):
+                if counters != read_hstate_counters(prog):
+                    issues.append("pool counters changed during scan")
+    elif not issues:
+        issues.append("no hstates (CONFIG_HUGETLBFS / debuginfo?)")
+    status = "mismatch" if mismatch else "ok"
+    return {
+        "source": "live" if live else "dump",
+        "status": "incomplete" if issues else status,
+        "issues": issues,
+        "hstates": results,
+    }
+
+
+def print_report(report):
+    note = ", non-atomic" if report["source"] == "live" else ""
+    print("source={source} status={status} "
+          "(counts in huge pages{note})".format(note=note, **report))
+    for hstate in report["hstates"]:
+        print("\n{size_kib} KiB: nr_huge_pages={nr_huge_pages} "
+              "free_huge_pages={free_huge_pages} "
+              "resv_huge_pages={resv_huge_pages}".format(**hstate))
+        extra = (" detached_resv={detached_resv}".format(**hstate)
+                 if "detached_resv" in hstate else "")
+        print("  inode_resv={inode_resv} private_resv={private_resv} "
+              "mounted_resv={mounted_resv}{extra}".format(extra=extra,
+                                                          **hstate))
+        print("  attributed={attributed} unattributed={unattributed:+d} "
+              "resv_floor={resv_floor} "
+              "floor_shortfall={floor_shortfall}".format(**hstate))
+        for sb in hstate["superblocks"]:
+            inodes = [inode for inode in sb["inodes"]
+                      if inode["outstanding"] != 0]
+            if not (inodes or sb["min_hpages"] or sb["rsv_hpages"]
+                    or sb["min_shortfall"]):
+                continue
+            path_str = (" path={!r}".format(sb["path"])
+                        if sb["path"] is not None else "")
+            print("  sb={sb:#x}{path_str} min_hpages={min_hpages} "
+                  "rsv_hpages={rsv_hpages}".format(path_str=path_str, **sb))
+            if sb["min_shortfall"]:
+                print("    min_shortfall={min_shortfall} "
+                      "used_hpages={used_hpages}".format(**sb))
+            for inode in inodes:
+                tail = ("excess={excess}".format(**inode)
+                        if "excess" in inode
+                        else "outstanding={outstanding}".format(**inode))
+                print("    ino={ino} name={name!r} "
+                      "resv_map_pages={resv_map_pages} "
+                      "instantiated={instantiated} "
+                      "{tail}".format(tail=tail, **inode))
+        for vma in hstate["private_mappings"]:
+            if vma["outstanding"]:
+                owner = ("tgid={tgid} comm={comm!r}" if vma["tgid"] is not None
+                         else "mm={mm:#x}").format(**vma)
+                print("  {owner} vma={vm_start:#x}-{vm_end:#x} "
+                      "consumed={consumed} outstanding={outstanding}"
+                      .format(owner=owner, **vma))
+        for sp in hstate.get("detached_subpools", ()):
+            print("  detached subpool={subpool:#x} min_hpages={min_hpages} "
+                  "rsv_hpages={rsv_hpages}".format(**sp))
+            short = (" min_shortfall={min_shortfall} "
+                     "used_hpages={used_hpages}".format(**sp)
+                     if sp["min_shortfall"] else "")
+            print("    folio={folio:#x}{short}".format(short=short, **sp))
+    for issue in report["issues"]:
+        print("  incomplete: {}".format(issue))
+
+
+def main():
+    parser = argparse.ArgumentParser(
+        usage="drgn -k %(prog)s [--json]\n"
+              "       drgn -c vmcore -s vmlinux %(prog)s [--json]",
+        description=__doc__,
+        formatter_class=argparse.RawDescriptionHelpFormatter,
+    )
+    parser.add_argument("--json", action="store_true",
+                        help="print the full report as JSON")
+    args = parser.parse_args()
+    report = collect(prog)
+    if args.json:
+        print(json.dumps(report, indent=2))
+    else:
+        print_report(report)
+    return {"ok": 0, "mismatch": 1, "incomplete": 2}[report["status"]]
+
+
+if __name__ == "__main__":
+    sys.exit(main())

---
base-commit: c8117bff684306f5c1f959d055cc2b24dd67b1eb
change-id: 20261126-hugetlb-resv-drgn-c7677f6f884d

Best regards,
--  
Aveline Noir <jm5905938@gmail.com>


