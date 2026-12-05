Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC2B7606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWEyUhvX
Received: by kanga.kvack.org (Postfix)
	id ED61A6B05B2; Sat,  5 Dec 2026 00:44:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAE456B05B3; Sat,  5 Dec 2026 00:44:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9D126B05B4; Sat,  5 Dec 2026 00:44:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 898DD6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:44:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B6BF9802D6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:44:30 +0000 (UTC)
X-FDA: 85508839500.13.9B040FE
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf31.hostedemail.com (Postfix) with ESMTP id BE99C20002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:44:28 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eWEyUhvX;
	spf=pass (imf31.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796449468;
	b=6nl1EEsqx/6mbhfO66bb+V7NZxAKtt0pwAjU46+CcMLaUIUw1rclxlGwE3W7MScbWqM2tV
	IDOUg6Em8hDY4coCLD4XHKawfbA/YmvbhUa2VupVw4E+5eCXNwXQZJ7EHOgDLVQNPdwU4K
	vP9dQ/4+zwum+N0+UPKI7sXNulL1kWE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796449468;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=LZyAgl1vYZFmfkxXob0nx8NOenvOsG6ZPs9IMY2ydNk=;
	b=yXURYKYGONTp+9az3SgRfWPUWp2skAJhnRkXQCESaf/y1TDi3YRY5PtcVxikvU0Y4PDnQx
	y4MBJj+yW7OfjLkgy4rXJ+gi2+h3gqbftc3mK28KqTx4MKq4Ega4couxxcC5dVk2v9yBOK
	8VK8y68/siqhiKuDvFBAGeKILKLQVSE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eWEyUhvX;
	spf=pass (imf31.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so5403685ad.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 21:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449467; x=1797054267; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LZyAgl1vYZFmfkxXob0nx8NOenvOsG6ZPs9IMY2ydNk=;
        b=eWEyUhvX68FW3QiiRWVYZWhqJEGzeIt9Z+k4H6v9XXJubx8qCj8NZh8ZjkwrRQ52qJ
         fEj90p2GPfKQq/UKDBR8XWyviQYtQKsMscWhCbZla/T7ra/yMFupwK/QRwpKYVCBsiJ/
         z4f3t0k0GN/otbZCRr8q4s28yZ24L+A7wdeHRmnUd/E6l331fRnLf3jZao9qMNSosA5q
         aRRWHmQMqkqjhzVwDN2JMt8rKaMUE8+bhiwePiUnJU2cZlHjbFxjvN0768IkOUAUIHTR
         MGU3zJut1hGXeU7LuBvC9tfmLJcOMqP5n7TWr7pwi9einqOnNcj/0HzmYNhU/IBQD45F
         Y8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449467; x=1797054267;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LZyAgl1vYZFmfkxXob0nx8NOenvOsG6ZPs9IMY2ydNk=;
        b=WSXHAXXFjwCazMabPCy/n1nVa7jIGct0zoEkh0GFDA2CkGadWPY0xk8u6WKYfHFcYV
         QSvWpJ19V/KKWVDP5zbj4HM9JbOsUP+Mv2FXuCRkjfgC6SYXmHM06sCeIhPqAWk9eSXk
         Xk1dDBUvVntpmfBdF5GT2OViz+q1DPk1AZ9eR1HuChKBT1qY0XcT0vmDAEw2f/Vy8nm0
         E5hP64eDfO5vjJwiRpxf+qY0HljhXHbjQ81SgZxvAGXhcBIqG8HFv/0Ej2qqJPurc0dt
         4YAjClobSGb//+NAXjzmtdc/Pf3AnPZwpu3L5uJ4Wh8W/va9nbwnT5or1ImVELHO/uDs
         WtyQ==
X-Forwarded-Encrypted: i=1; AL+hErEUNaQjnsPJADKKIlPW41+fGcq3EuoylM4gdiz6L2+CRqDuwCevInuJfYzTMwV1FhBsuO+dVwRKSQ==@kvack.org
X-Gm-Message-State: AB4q+uF7HLgvMSOjvqqfMOY/KkzXgq/NpLrJCrKCxvy5yDllCCmD1r/v
	ZdZ0CX4ucyEIQ3Jc44W4QMqGh33EqgXca2E4mv9fRlgq55Sh07T/y6g6
X-Gm-Gg: AZFdTZfpWraJX7muFLXUf1NJRz1oTW/dRwbWrPnBgQ75MOUBGcN/k3V6JPQgP9ul+8N
	XPEfxMIY28Q7n/XagTytkprIbtIGP00+zGWAf1xXJxa/YDnC/qXGNE5mlT/1efrARUI8T4Gs+JC
	2z8/9bTMtTySfQ6X7pi/1Ps6VH2lVS81B8atGpqcDFGp/1scrLAHXo5mAqpP66v/Ytnw3IRtVHL
	f13XNPIfAQYIMmvHX5Gc9H/j/P2m2/SYti0HUmu1cFUV8ZT9nIRpwBTmLdmh6JAOqXRX6GAoZkC
	JE9ztKUITtqDKASuTAJSJ9sdpqOInVyMlLcQLnuO83/P/OX8DUspAYeSIoklQW3sUXtJRReIXaP
	W/FVBggotHu/RKRy9Z/rDvaRzLOuUWI1T+ze66eH6xAiVsew3NH0QO9bUVgUJPqsylQKOtPrg9P
	zjktyUkqVo0RS0VCrYBgLTm/Nf37kFhPoJiRHkoA9SbS8/fO0EhUEJoBQfS8URFw9CXQ0M3A3TI
	rA0NiWpscfKTw+NOeDn9FILJcggwE4g0C5yFbrhNZTKIVrQsAP3SLqGCIQD5OUtMVBOfLIoeBi1
	qAvSMluks9+VhRFazc8fp7jchOO0QqM+GWhUut3vvPSZPJNwyffmHBS0OSBHZBGpi657PPRcWF7
	K5EKlvByajqz6cs/2PiIt41ALoV5YdBy2r45D8YVYZnAMxwafuP2CxSVzGZbKHw==
X-Received: by 2002:a17:902:ef50:b0:2e9:cd03:b432 with SMTP id d9443c01a7336-2f1ba265075mr35436235ad.60.1796449467135;
        Fri, 04 Dec 2026 21:44:27 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm22326605ad.23.2026.12.04.21.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:44:26 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 16:33:41 +1100
Subject: [PATCH v2] tools/mm: add a drgn script to show HugeTLB
 reservations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OQQ7CIBBFr2JYO1qwQuPKe5gugE4B01IDLdE0v
 bulmrhz+SZvXv5MIgaHkVx2MwmYXHSDX4Htd0Rb6Q2Ca1YmrGCcUsbBTgbHTkHAmKAJxoMWXIi
 Wt1VVNmT9ewRs3XNr3uoPx0ndUY85lA0lI4IK0mubT9/k8ZfMQhati+MQXtu6RHPw35BEgcKpP
 EuOKHRR6avppesOeuhJvSzLG3dE0vTtAAAA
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
 ye.liu@linux.dev, linux-debuggers@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: BE99C20002
X-Rspamd-Server: rspam03
X-Stat-Signature: 84ndc9i1xtkjymmynygjf9esxtue3hzq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796449468-919759
X-HE-Meta: U2FsdGVkX19yWaAAws0roon6pWXesiz7bnQi+3720IAg1sal4J4ewzp84CndVpTrKVYseWE97eUtKYhvyltWgz81tH7wcW+8rkhNNSlzgcHHToC/q/ApiqACc2noiR+mWqb7qw5DLOf7mMFDM2uVdbuSzKqoFZzs2dtCaYU5M+efyyWkPxAB64wza0tFlilLIzFegjOw7RqVgL+6+iefK8LDsk0n24KcILtC1p7UuutUTUQ1lro9ZozqavY+4HwEFfzWACqoD2zVw1EJcpnA0d5I+rBOhqD2tJJVRzgMjOBTH2aeil7E/k6GIssh7gYgR4oq//oV9gciPlupAS87F1E2gHxCRA2rt6d7F7BZEwIivP6YJOrmWAGpLhaGSiywWWJAkaLe6tTQB06OiWTfeZlOVmLxfyYNojxbrCNfMex+Iap58fgNdaFOAknhzw9mi/FcLPYhT1iYzY5fTIKPhc31Rzurtmqk+HxqvPnarkY7X/cegw+e6tUvBGRR4HVWVf+fLUcnCw0HPEfHkBw8In30OtPVQ8jolT5fPRgN2LcVRKIAuWhhVhPGhkiOsHItRPxDyQRPwfwB9U07jOgioux4eUx8NRGafIuqdBb7frhb6GbkfG9PHBs428fOQPtCMhawRo2A1rK1AOldyeRQwmgnIM8IS7KoQJblvyEKnPU1gTjA1gN30KZpXsFy4yHwvWO5yUr3+XKc+WlNqhvVxF6Jl37+KDcOJSefDIB0OF5AbHnwk/cUYln6PX4aXMRvBx0rBTQxd0+CsBWIjUsJ0cluV0+BM34QIV33U0i/DAsIQCtfkNc/kgFTjcdMjvv1h1xF5VxhGE/Ls63tvuyl1QU7sbDu0Tdki8ioNoCppJGFAWIIF+fzdBXmyzKdATSjDZ0o2aH3uxQP56PdQp7aFaWHGfUNPOcf3d8SeXrrnQp9+Bkzsq98siDpgAiUuYWurucGQD/lqttDeU4NoKk
 Bf3UPwTs
 wrCtLsknrOBUWM4/VRrE4DUTutjOs4oRuZ2QSk/F9QJbKUFDQJElOwOYmFk9lqKwAWYcwLFjlVGQ62OUGS9T1qLPf6MSO3GVDfWy8BQFhRM7ag8ITv/rjwKeh3SDiAHA6ak9Fa6mC6d1soI55lHHz9iDc5ne43xFOO6YmsjrvjZFHg7hbddRsNi/8vaVXBZrbRsNgIHHQFoLNHny8HNVaDsy7hgj0jO5vKd6fBpTEj9wfCWYFYBefRv+pLtM4sd7r0St7SVzfmMdglkSQmXi/ihwiDFF+iRlYVDrfDFiI6CRAZ9A9BaDTY74fmde9vOtFTVEcKDhZRD9cUMSXfQtStOy6AI6nsPIpajvwEu2G+l2l7/yArBbT5qN3Zw+/NeefN38R6DoSOqVGz40vPsC+jzQbve5rBmrmqSu0T/rnAq27jpVNjUMcNvV6ikN7cOx7qTscp0QPuJ0bpNVkUsASgAKf6St9A3kxRBo9a5q9U55D2zdZGyCgurdF43IuN2UMjrcXbmW2KoBNuJPKi3kwdU0A3LmQKWdH+V2NKhLVJ7iiV13Try7GjmY1wzvLavMABI21I7OdQvy3JQgvt+WIqst/o2k7EbZCyyrzoQRZcLMIL1TvBjX8mylNwPaG2rfHGTRWNZbZ9QrqzPIe+Qdt1p3cnBxMEg7NdBnX5cCWSVqcgjdj7/kHId0XHCEw7h8iWgodzbCn4DaMYhy7qK2JGuk0OXzeM1GYvkQvWmGw5tGTmVzLyFZLyzmjWuA5y/mp12XsS8GKTtT6UQJs6fFyqv/CYIG0bNXyeTe4x9iZf5HTx/lJD7/VMnHEsuE/PXBPfbLyCuvQ8zE/JC/sAM3LPq/swA==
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

Probe the target kernel layout for VMA flag bits, reservation maps and
subpool pointers so the same script can read older vmcores.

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
v2 follows Vlastimil's suggestion and detects the target kernel layout
from the available struct fields and constants. On older kernels, it
falls back to the legacy VMA flag masks, reads the reservation map from
the inode mapping, and reads the subpool pointer from the tail page.

Tested with drgn 0.3.0 on x86-64 QEMU vmcores from Linux 5.14, 5.15,
6.1, 6.6, 6.12 and 6.18.

Previous version
https://lore.kernel.org/r/20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com
---
 MAINTAINERS                   |   5 +
 tools/mm/show_hugetlb_resv.py | 461 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 466 insertions(+)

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
index 000000000000..a3ee2dd62256
--- /dev/null
+++ b/tools/mm/show_hugetlb_resv.py
@@ -0,0 +1,461 @@
+#!/usr/bin/env drgn
+# SPDX-License-Identifier: GPL-2.0-only
+"""Show where HugeTLB reservations are held, per huge page size.
+
+For each huge page size, compares resv_huge_pages against hugetlbfs
+inodes, private owner VMAs and unused subpool reserves, and flags
+subpools below their minimum.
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
+from drgn.helpers.linux.mm import for_each_vma
+from drgn.helpers.linux.pid import for_each_task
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
+def read_inode(inode, hpage_size, legacy_map_member):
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
+            dentry = container_of(alias, "struct dentry", "d_alias")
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
+def collect_superblock(sb, sbi, legacy_map_member, mounted_spools, issues):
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
+            try:
+                if stat.S_ISREG(int(inode.i_mode)):
+                    inodes[int(inode)] = read_inode(inode, hpage_size,
+                                                    legacy_map_member)
+            except Exception as err:
+                issues.append(f"inode {int(inode):#x}: {error_text(err)}")
+    return int(h), {
+        "sb": int(sb),
+        "path": init_ns_mount_path(sb),
+        **limits,
+        "inodes": list(inodes.values()),
+    }
+
+
+def hugetlbfs_superblocks(prog, mounted_spools, issues):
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
+        for sb in hlist_for_each_entry("struct super_block", head,
+                                       "s_instances"):
+            with record_errors(issues, f"sb {int(sb):#x}"):
+                sbi = cast("struct hugetlbfs_sb_info *", sb.s_fs_info.read_())
+                if not sbi:
+                    continue
+                hstate_addr, sb_info = collect_superblock(sb, sbi,
+                                                          legacy_map_member,
+                                                          mounted_spools,
+                                                          issues)
+                by_hstate[hstate_addr].append(sb_info)
+    return by_hstate
+
+
+def owner_vmas(task, mm, vm_hugetlb, vm_mayshare, base_page_size):
+    tgid = int(task.tgid)
+    comm = task.comm.string_().decode(errors="replace")
+    for vma in for_each_vma(mm):
+        flags = int(vma.vm_flags)
+        if not flags & vm_hugetlb or flags & vm_mayshare:
+            continue
+        # Fork clears the child's copy of the pointer; the parent stays owner.
+        tagged = int(vma.vm_private_data)
+        if not tagged & HPAGE_RESV_OWNER:
+            continue
+        resv_map_addr = tagged & ~HPAGE_RESV_MASK
+        inode = vma.vm_file.f_inode.read_()
+        sb = inode.i_sb.read_()
+        h = cast("struct hugetlbfs_sb_info *", sb.s_fs_info).hstate.read_()
+        order = int(h.order)
+        vm_start, vm_end = int(vma.vm_start), int(vma.vm_end)
+        # Half-open [from_index, to_index) in huge-page offsets.
+        from_index = int(vma.vm_pgoff) >> order
+        vma_pages = (vm_end - vm_start) // (base_page_size << order)
+        yield int(h), {
+            "tgid": tgid,
+            "comm": comm,
+            "mm": int(mm),
+            "vm_start": vm_start,
+            "vm_end": vm_end,
+            "inode": int(inode),
+            "sb": int(sb),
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
+def private_mappings(prog, issues):
+    by_resv_map, vmas_by_hstate = defaultdict(list), defaultdict(list)
+    seen_mms = set()
+    with record_errors(issues, "private tasks"):
+        vm_hugetlb = vma_flag_mask(prog, "VMA_HUGETLB_BIT", 0x00400000)
+        vm_mayshare = vma_flag_mask(prog, "VMA_MAYSHARE_BIT", 0x00000080)
+        base_page_size = int(prog["PAGE_SIZE"])
+        for task in for_each_task(prog):
+            try:
+                mm = task.mm.read_()
+                mm_addr = int(mm)
+                if not mm_addr or mm_addr in seen_mms:
+                    continue
+                seen_mms.add(mm_addr)
+                for hstate_addr, vma in list(owner_vmas(task, mm, vm_hugetlb,
+                                                        vm_mayshare,
+                                                        base_page_size)):
+                    by_resv_map[vma["resv_map"]].append((hstate_addr, vma))
+            except Exception as err:
+                issues.append(f"task {int(task):#x}: {error_text(err)}")
+    # Split VMAs can share a resv_map. Count only the entries in each VMA.
+    for resv_map_addr, entries in by_resv_map.items():
+        with record_errors(issues, f"private resv_map {resv_map_addr:#x}"):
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
+        superblocks = hugetlbfs_superblocks(prog, mounted_spools, issues)
+        private = private_mappings(prog, issues)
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
+                print("  tgid={tgid} comm={comm!r} "
+                      "vma={vm_start:#x}-{vm_end:#x} consumed={consumed} "
+                      "outstanding={outstanding}".format(**vma))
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


