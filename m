Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A455D606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bXFG0mAK
Received: by kanga.kvack.org (Postfix)
	id 9FBB86B05B1; Mon,  7 Dec 2026 08:38:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D36D6B05C4; Mon,  7 Dec 2026 08:38:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E9BD6B05C5; Mon,  7 Dec 2026 08:38:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 29C856B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C56861A08E1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:31 +0000 (UTC)
X-FDA: 85517291622.20.39577A6
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0669080007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:29 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=bXFG0mAK;
	dmarc=none;
	spf=none (imf30.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.43) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650710;
	b=x063ZUq3AxR5SWWkLCBFvRQPGOGYIQ+ord7adQU1LC3GONZM1TD2Tfy5gP18T/FV4BX5t8
	vtgncER0u7m6PapMHLHr4t1puB8dEQV12aZ9o4lzvpWrsDfsBTNGpmPyK7JO2ey4rVS9oN
	8woCvfttsgUp/YJD5QiB7XsK/H95+To=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
	b=n57QTb0A/m+IzQHU858lrWCGDLolNbdEQqxkqhi3l4B8UwaK5sLp4h24mrW//wJxXhnNB8
	odE8or00Lu6VAbAS4qdlqsSVNUXGX/XKAKtEexdsKL2Egz/NZPvLulqJ8tC4ogag/ym0E5
	aRrwAs0WSXKX5MYhkhMxcle0xlZ3ya0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=bXFG0mAK;
	dmarc=none;
	spf=none (imf30.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.43) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2091629f8f.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650709; x=1797255509; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
        b=bXFG0mAKPO8HEwJp65UqpbYWc2EyI1YQDoYwaupghbu1i3zCOsZlN/0KyvSYvrgp1W
         49Keh1sbKOQo33/sTmnm0ryXFkPWfXXzajHtpBhhBO8bk4NTUW4wXWvLUzI5XHYt30hy
         jDgU9BXYmgTFEXGItj/mBZzueW+F70aIRqWsPrgHd1J2DCyU88JwzBonkFkQ+Ehoq9N5
         W4+EKzITI9HnH8ZcbGqTWDMDE/+t4uS1UEqCj3NWxSuRGgsrmYoog3xa+ulDtM9Q0/4A
         F34fR7x/h00nLYE+Hgi/OWe9BpwLL6DTD69ASkq/uxEEulZWQq3hd+3GJ4wX8exr1C+a
         JuiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650709; x=1797255509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
        b=DO7GjARbojkPoZJyC5/EBFKYEs1dXEklvWSBo86DueiLOtpLtP3w9vKYOldhWI/2Kn
         kXMcOdCCjCPHyIrh+9dmPdj9SiZ00rIDubyyZvluXs7g6gEVWKBp4ohw4xhmR2IavcMl
         DZHqKZ4hiV1Hmy6LR9D7XU93+rPdk8uE8hUdmxME5Ct0+dkRqNFl27AAHav+APljS1jO
         IkOcFVLjEkjhRUD52+yiw2AIWBj/8wxPag8SjfC/M3wl0XDClCz1eVAhU6SW54qpA9U8
         jll6kvbu8lWQOjpNmoqC40vv+xSRCdEzguYYgzUKuYSZt+Xt3iUQb3pbqrEo3LOcHjDQ
         6qSg==
X-Forwarded-Encrypted: i=1; AL+hErFaowhHwtzGvJ9OUP0BouRAcXembxMQR2YpcXOygCgbWPgm2ASEJM2fS0/IBxFooB1JEUYR6qKwHA==@kvack.org
X-Gm-Message-State: AB4q+uHodjRL5vpgi9u5SID7AscpSQE346wRj/h+HJr8rmzITIhMweoM
	Lwx9ZC8/AUh0uv1W8FEDGf8OYgff5+LxqDMmVH70rcnWhXNnsum9nwZQB5Npwxz6/Pc=
X-Gm-Gg: AZFdTZcLdWhAzj4vMlxaRAgIclR/MqBHCudDNwzfriKdoHlecwRXYgBZB03lZ7LnDha
	CjwoS1zD4NASJz2gl9rBvRMwjV1vEI6imxc3CojVzS9TvHsBHfgDhIr2yB3dbQ242SKXoXosBDs
	VNF6tbXdNL9vq2BjMzoJc2YtTc8TGw1AeDQvruz+tKnGcuVhKp92QHZ2cP09VRLvGSkjYiDu4Fc
	taJE4leS90ksxZTEvqJ7ycJDVr2K1FzbgUhKTDzRcJmsCEYVRMAIoZR/UP7ma6kvnrcVgucHCCE
	CY5wBjiu2ZTd3qW49sc1vNWYqzRsUAKhFTkgTX2aFFdXMzuUN0ilznNaHX8f0z8SDGmZqG60b37
	X0cspJTCJvAqolDeZtrBEAGqg+EIxxIDWb3xuTmory1QgIvYrudHmufuj1rOlqzP9RQFHXXXh4N
	cMl55mNZe1dRnSUmcxVwRrnDm5GYxzh1Vc8bySMFLUGRcDaA6aPjgSyiH2z6NrbTsxwmsbhrhmG
	Dbv/txo9tt9sUQdHKuvMa9uIuYn3Wklbb0mVKfBTiAneEQczhHRL4JQFZ4zYj0ouyptK3aTgF6g
	ptbyXb5b0Fs+C6cEuNDADxLSowFjuZPZlVf59kJWyBagFAekbGxL
X-Received: by 2002:a05:6000:2003:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4d1e9b20846mr20728326f8f.15.1796650708734;
        Mon, 07 Dec 2026 05:38:28 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:28 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 10/10] scripts/gdb: Decode compressed stack depot frames
Date: Mon,  7 Dec 2026 13:38:07 +0000
Message-ID: <20261207133807.3175503-11-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1nqy3y9ps9ty1i4n8p3ops6y1e75itgz
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0669080007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796650709-857494
X-HE-Meta: U2FsdGVkX1/dISrRyVFx4Gg/om8ksiuZMj1cChaVDFTUu7UxU4xKSfdJSZ2PaulMqLW2DJsT8LrT3B273KCiIfGXvIdNTgdldMLYZeBXxKJG7xMaQar52p8JA2qGp01EJO7CRG8NvSrAgyCPu3HMy3dBWX7qrHZA4fWtIDlK55ShaHAbf7AowKU458hnmUVHzzDe3X0sTXurZ/wMUAwQ3qtU0Rm5uvIIAVZiO6FRssOFK2WQ6+3BkLCHkG//fEjbEFQ/4Tnd4Lxzzhqgjxbon0B79DpFc47/uNeWLeoh0BIVy3O140mui0aKpZqM9umebBZdfJeiW4VbV13xhiWTt2+0WHPjuZ87PTmLiohY/t8IVJPNIGHnxp1sV7aK8MTpPLrSP8HxjZ6CdX5cAWPeD+kGt4+27VgiwCZdKsWkyC7+rhs+aEATIINpesXXT4P/xiBEzJBnJ6LC8mVP0DswcmzYBKps4mw85ho8WJhUbW5LW/f4TsmTDkwL7pjxNWuqc6+vUsJC9kR1FGNt0eQWGyRcScNKv3z0EH1FWkjI3CkvBOq3UJz2MwB3Q4nsHJkS6a7n1vu8XXBU19HhB96sZa7i4G6fFShUd9iCekskhY6nhjITJ/pM3KkuWJVu+HRSh3/oR/CghzWP1sDuXyX1hSUYwAHnGuNzznI8bfKc4jg0QzcRWivcsfio9myOSGeUoo77ss3kfo8956aRLF/EK6/FGVOI1LjdUPzQ9q2f1POwHTegkAM/l4L/TwvNfYcaYy44lBm0dyn7pblrc411KwosH7YwbTz2ob4Q7LOh2JS7Q70FN05CM39rDvOOGo5WO6Xba204J+iNVCbQi0U2qpxdflNL9iIlBqWKY5844ebXz1pPMsySm7D6aArhFsph+wxMKZxrEPMIodTgEcrbhI9flSH0Ve4vAlKlaqG3XGzIud9oxkASH+vidC9JBYPM++SSXT1aJZHcaOpnKWt
 5g/QjgwJ
 HuT+fSeK93jeNy7vPvEWv+URe09QPa5EFKX3gyiLW4vKlEARYE/21KiXNdjsNH3tZnnOo7PzBRLuE/VQOvUdRFpek7ZRKh0V6FzWcNTjDccArSZfa0HNBw4CKG+kAWnsyRTE8RsjC8kCGpvR3kow3fvxpf38d9JN3uWY76N/O+weTswoAr/Gxy4p/bJz3APSSOa2vKdHRmKypV+U/zY/RcmmzGL0nEJ3i3LOrvKIZbOarG6UajqH+XJtpqptoIEPdqeoq8JV1t3cW/QJpOAriJWw722E6ZBepuxDmYPnAqDwowjSn12HH9g/XOTRpbA/gHWuMVbN3B+9zIBl2WWgGBj7Ix6CLZu8ivPOCiR4tnhM33VGQoVt8Spg8EGnu+b5eMOMATyNKZay4Y+M5cT0vR+n7s6otV9xO3DxiGiGazUZODS98TxWFrxTFTxRI/lXCoTUSkh6fIehKSUd+q/ZaD6yrCRn0c2E+sSagLZxL428ff0SY2jahk82thVUZNffwCzYIA1noTE54E3zbAEy0y83y5AOGSZCrpiFdG3OhwFgNABLan1Ar65MV3fsboY7BzVegsdw7xooIRisBvzd/vlyTFxgeroSLnirHcmoncKV4J48=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

lx-stack_depot_lookup reads stack_record->entries directly and would
misread compressed frames as full-width addresses. Export
STACK_RECORD_COMPRESSED through constants.py.in and decompress frames
the same way as depot_frame_decompress().

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 scripts/gdb/linux/constants.py.in |  5 +++++
 scripts/gdb/linux/stackdepot.py   | 19 +++++++++++++++----
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/scripts/gdb/linux/constants.py.in b/scripts/gdb/linux/constants.py.in
index dab8b80bed69..da6b39c3dc13 100644
--- a/scripts/gdb/linux/constants.py.in
+++ b/scripts/gdb/linux/constants.py.in
@@ -22,6 +22,7 @@
 #include <linux/radix-tree.h>
 #include <linux/maple_tree.h>
 #include <linux/slab.h>
+#include <linux/stackdepot.h>
 #include <linux/threads.h>
 #include <linux/vmalloc.h>
 
@@ -112,6 +113,10 @@ if IS_BUILTIN(CONFIG_PAGE_OWNER):
     LX_GDBPARSED(PAGE_EXT_OWNER)
     LX_GDBPARSED(PAGE_EXT_OWNER_ALLOCATED)
 
+/* linux/stackdepot.h */
+if IS_BUILTIN(CONFIG_STACKDEPOT):
+    LX_GDBPARSED(STACK_RECORD_COMPRESSED)
+
 /* linux/slab.h */
 LX_GDBPARSED(SLAB_RED_ZONE)
 LX_GDBPARSED(SLAB_POISON)
diff --git a/scripts/gdb/linux/stackdepot.py b/scripts/gdb/linux/stackdepot.py
index aaa18af25cd1..49927f03baf4 100644
--- a/scripts/gdb/linux/stackdepot.py
+++ b/scripts/gdb/linux/stackdepot.py
@@ -20,6 +20,17 @@ def help():
     gdb.write("Unrecognized command\n")
     raise gdb.GdbError(t)
 
+def stack_record_entry(stack, i):
+    if not int(stack['flags']) & constants.LX_STACK_RECORD_COMPRESSED:
+        return int(stack['entries'][i])
+
+    # Mirror depot_frame_decompress().
+    payload = int(stack['compressed_entries'][i])
+    if payload & 0x80000000:
+        payload -= 1 << 32
+    stext = int(gdb.parse_and_eval("(unsigned long)&_stext"))
+    return (stext + payload) & 0xffffffffffffffff
+
 def stack_depot_fetch(handle):
     global DEPOT_STACK_ALIGN
     global stack_record_type
@@ -40,7 +51,7 @@ def stack_depot_fetch(handle):
     pool_index = parts['pool_index_plus_1'] - 1
     if pool_index >= pools_num:
         gdb.write("pool index %d out of bounds (%d) for stack id 0x%08x\n" % (pool_index, pools_num, handle))
-        return gdb.Value(0), 0
+        return [], 0
 
     stack_pools = gdb.parse_and_eval('stack_pools')
 
@@ -48,10 +59,10 @@ def stack_depot_fetch(handle):
         pool = stack_pools[pool_index]
         stack = (pool + gdb.Value(offset).cast(utils.get_size_t_type())).cast(stack_record_type.get_type().pointer())
         size = int(stack['size'].cast(utils.get_ulong_type()))
-        return stack['entries'], size
+        return [stack_record_entry(stack, i) for i in range(size)], size
     except Exception as e:
         gdb.write("%s\n" % e)
-        return gdb.Value(0), 0
+        return [], 0
 
 def stack_depot_print(handle):
     if not constants.LX_CONFIG_STACKDEPOT:
@@ -61,7 +72,7 @@ def stack_depot_print(handle):
     if nr_entries > 0:
         for i in range(0, nr_entries):
             try:
-                gdb.execute("x /i 0x%x" % (int(entries[i])))
+                gdb.execute("x /i 0x%x" % entries[i])
             except Exception as e:
                 gdb.write("%s\n" % e)
 
-- 
2.43.0


