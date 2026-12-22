Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BA0C606A68A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EZtc6M+O
Received: by kanga.kvack.org (Postfix)
	id D7B156B05C5; Tue, 22 Dec 2026 11:25:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D05836B05C6; Tue, 22 Dec 2026 11:25:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCDA36B05C7; Tue, 22 Dec 2026 11:25:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7060F6B05C5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A220E1614F7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:13 +0000 (UTC)
X-FDA: 85572143706.14.4E7A90B
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf05.hostedemail.com (Postfix) with ESMTP id C7F91100017
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:11 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=EZtc6M+O;
	dmarc=none;
	spf=none (imf05.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.46) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956711;
	b=ImqJrJ0xmK5tvX+uFgCGbUOo8Hb2JCGbNYk6PwcQSdYI1ZO7MaGS5TYnIrOEwvEZnCpoEM
	Lad3yqtI4vekmS1yYL9uOWlh6g/jk6Tcg3DC7ltX27hnjED9k77HLXJHV+L/xB5MQZG9m5
	WL9oEEtDAaNd3X6TKafrQKVyuIGA2oI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956711;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
	b=su9COVjomPPX92sHQtRCnvxKBIMvLnBugW2Sv8UntxgB8Dg2U+YmJLEaIxEA04b02YdPst
	SAS4SOi4nxOL6BVXm/KOfv0k4Zn71I0SmYXTpoe2dCl3GdOdJIPRAAuK8ZhO7o/tmqdt1n
	fSRUdRI1sTcQkrjKVgG387S2+D/qkVo=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=EZtc6M+O;
	dmarc=none;
	spf=none (imf05.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.46) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efdb556955so495982f8f.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956710; x=1798561510; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
        b=EZtc6M+OOSpCvuqRJulDspmSNnYCdhQarc2KmyEWm2/Zl/vmGv2rw+Kwk0rzp7Li2v
         GFjm7I11fWs6JhicLYg1Tdtw4tLfxEhmrQhu6/D1Vk78Hy7suu7OfZYCJIz2RVJ9Dp37
         PVdfPp2nBpBn/fHDZyRvMmGKJyEEVYrCHsinV6xFlzmBdbXYitNgWz/BvUSvEKQ25Q8f
         PnmDk/I3HpW+Krq2NhXO5Pbx5z914pBsucvMcezDX93i98+pV5jW5bh5gQrzkggM0oAd
         Aq+RYzjtOryIuZCXPTs2XsmgXsKYEOvg0FfgQNLboht88fhCERYEPEzdbQtt/vp+iyYQ
         W0YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956710; x=1798561510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
        b=AfyWI5wjpVVOdFifAHkXWt5/PlrkQ6s8FhFlnvSDN5Y82/iBsJSfcQEzql7OmTSnEN
         yv7BBSeHZRYs+bCBvrRkMfsbuO+rwmGwk/dWs353AzuCV8DjbNjcekDYcnVRrYfOAbRC
         csvnX7cksgq1MTpDWDXhJNgaoDetS5+R3jjfpa+VZ7aXxHAsrcEk9HATMUu4PyeLGa9r
         q99oeNpKlywcfG+kzdjLLz93Xogo1bhJ9S36i8x14e+GspItCbwZIJB3vpJQpQRxLeHM
         3BSfzqwijUIvKz9npd89UMYPPkhEZvnJ1sZChYqI+GTHYKqkKaIRaCIs6khJS27ahEev
         Q6Ng==
X-Forwarded-Encrypted: i=1; AL+hErGYkhkJYhdaOAeLV9IeCvruP5LxU741wIEFTnXYrfB+HZUrTVjElkKVKJnsmmQOphkziiL0s8/CMg==@kvack.org
X-Gm-Message-State: AB4q+uE13S4rOpuEFkXuWk1cPlwZpvN285eL4+v13ne8gUWZP3jL2xMz
	TDluAFFL0986kLgJwtR3qGv6THTnJ3MaCV4sWYN2yX2ftnDxCfXUs8xai/VRlfjzgUA=
X-Gm-Gg: AZFdTZdMIb5pwTHv2IgAC3eSw39NhwmDxys7ica/lE1mu8L/5gnmHmIOcGG7dtgx/Ws
	pEwof/KFcDd+I8u0omAdYDeni8Sq/cd70eUQfo5Mbl3wcnyoj3H6P/JVLtFZKhhXmsr84Han096
	52xZf/XOdoFxBrKB9qliC3txazj04L4PDyrmC9jH3v6ykMM0Jrh4FVOXuvKPJmAJSuTOx1F/Fs1
	JkmDWMpTFGtNrBtB0s8Vmor8/HMFyxyM3BNkmFy3Hr/5/XCvvwJ+uMnRr+DKKO6KEuvrfr7swtT
	0stvyndzOhKjWn4etKzk5WEbsQTxcvzys2BG6JDzcGuF7Zhln8ue8mlZhjhY5qnG9EUhzcnkV5v
	+6meashYajjjb06ENuXeTF45uWEU7MEP+6FSu3DL4T2INXOW5tQKxLXlpol3Dav9HjMP0OhN+8U
	bgjpUpzc47ev6NUMig72lNdDPGomN8XRQ+VoZBR0C3kxjSTmPj/uZiPJP3YO22/hiVG2+v0rjvh
	BQWgQdgUDuPWwdTeJzaXscwOmBTGndnextoGXz9eqwffYiNk7xECslkEIzWALYffOJFN21lQDQY
	Of4TFK8tM00Qxygf6ZnwE/bjq23uate4xQavU/wlaBCHx6kRdvzIxEvmgyKzWV61d9k0y2XMzyR
	B1A==
X-Received: by 2002:adf:e012:0:20b0:4ef:f9b2:b41d with SMTP id ffacd0b85a97d-4f005ffb7cdmr3781662f8f.19.1797956710462;
        Tue, 22 Dec 2026 08:25:10 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:09 -0800 (PST)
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
Subject: [PATCH v6 10/10] scripts/gdb: Decode compressed stack depot frames
Date: Tue, 22 Dec 2026 16:24:51 +0000
Message-ID: <20261222162451.986282-11-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fw5n19b34bk9aahih56f9p7bkt4w7e5y
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C7F91100017
X-HE-Tag: 1797956711-831756
X-HE-Meta: U2FsdGVkX186ryDjtTgdI0Bxoxt8H1uTF0VwsFSqa/VKWu8GLp3ObKOYrBHTP4AGFtlq52ag4mFZRs4uBh1DTA9UHn3paa69zE5ZOS80ThhuuHhcWToMvk8oWnIoF6oSqa7URhtyH1qAEpWiaGqMd6JdUUy0OWJqpa1f0UeKfXkqBvY5b9e0N3eogFoOb8tqWyMA6At/sG9GIC+Klb2j0s3ETI9sEmmhRwVQUy9pqOOayeIPLpqBDpCnrwMYyKAxrmJ6kEhKlQzRdXPgYW96Vp1ghpLJnz3h1JHXHFv9/5m2cgIECkMAPOgOO0miF9Pr6kyqd4pwA19s1s/ofGo+OGAWdNb+q9fF/KknLjXrPDFOQn+6kekRu5z5FE2bDO2F4CCKjLts30gkpNxPeVEzQey9c5kAo4Wtg7gqqW4A6kCIDGJmS5JEL4E+Ej1RHuOwTEzmuoBY2gnmdVRpAUdxMGTgjIaYkREOUY5PrQuVYt3KDQf+ApO1yk2Fz85oGVjrqHbSaFgFmkNTarHq/bb/yKkWgOxaY8REE9+U3aeyPAU8pHsepAczforJButEoPz3HR54cILQQsYv74RW3ZzqoyhJYtLNnRJMZUjD0PjpwO7eboIhmmo1PsFoz4xWVb4LIlSESqRKUKtIrBusGTaUgI6RlTfMQGdMRDD2e5zalOAXjl6EdfTvlRb8u8ihuZSC0Hn68wmMwXjYFdRKhx4DkTK38LUXAd42acETTT/WG30JdJ91a72R3wH1JUE86zurB1pwCjmwbNtuSXYPYTwV7yMegcYwI+vM2MGyM4/fcotzC+z3GX4k2rNCmuU2zmk0WvlkI6jOlNk9c5em8PZuGQ80pcmSTU0LAfsZ2xT/pCEpqLSm/0UeeYG05XprE6fZBw1ZLeFT/0gQwmUOeaxzEeWCT3bXMrCxZzw8Ui/oH5gHz1j/sT/Epcn1JqkelI7wyAvsXh52VaS1Dpuh42y
 fxSSpetr
 Wt6n7s2UJICnY59Ye9PplVlZQzwM60dhVJSCaNKzPl+acxomI7vMktLb5d7mVQXwNn96qtEMwTOYluafFCGEvnKpZHrrkGiUBAWOH88+6Q6ZUmokPp9W5dJqLypoMACpjZf5fNDD+Im1YOVIjdnPN9nByXMww1EJ+rfjq4dTkcoepbWq4BzZZiNrOZbNqd194x4oYgDi5TyT86hNGHRHZoN3i+rKKd0DAL3R6dPEY9NZmtmuIxXgdHc8NNwfInR9C+W+fA+qiNTnWkE/8DBUmx4tIvEKWUklj1+VAIEEVPJiK2eHE9cMc/NVG7glq3mw69XftswcEmSuicVDOb13ZLxOodV40BKL1AB53h4VcFkAqhDjTaxEFvtjbCE5Fu2H6pIay5lKPPqohPK2JUeotVWmLUxZXJAUtBWKrA9Lq1Muouj5Vie5S1SUp8EHpjhIlHnTXRL9WBBz6VBNQRt+2Hi9VJnSMQR5gruUEPa2OYVNEzamYVAtyNww2JmXxqm2mbT9jAJbFXC2YQB+nars0tQCK1OH3OVOxCMeuArO5wfj6Zw0nFUcgO/2QL0McBTTq+vY42jTMrzMqHbHurMq3GBA0aKJ+IZGbUkrYnAagYKUgH9jDDqyTyAaVLQ==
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
index dab8b80bed698..da6b39c3dc13f 100644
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
index aaa18af25cd12..49927f03baf47 100644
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


