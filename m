Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04250606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=C0Fh1oos
Received: by kanga.kvack.org (Postfix)
	id 951876B05B5; Wed,  9 Dec 2026 06:30:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 929996B05B6; Wed,  9 Dec 2026 06:30:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83D416B05B7; Wed,  9 Dec 2026 06:30:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 56F506B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:43 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E8B621A039B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:42 +0000 (UTC)
X-FDA: 85524227124.26.A3ABFA4
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1D47620012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:40 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=C0Fh1oos;
	spf=pass (imf31.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815841;
	b=Lh6c98CUXAnY2+jWZCFWY1/84JGj85hqClAUEpENC0YMMpu225u8cyTGqotKvhNWRWrW0x
	LiiTai9Kucx7jVb/aTLXgalDpResXl6c9RcH6hlOJNh2TYx3aK3Xo5MF4iAXvXe0oz1WR4
	9rXxsRzNVaDrBaAUe8te1Ow48cJMVMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pHkC5MAK3RtVinbsJYwb2t95KrdAJ7wIrSmM969ARH8=;
	b=0zJZbn8ilNGjdS/A7RheNSkz5Goq4aWkgA3Hw3skljk44rerEOD/3YUpVJfNVS6qvrkVPV
	Q7EHvYkpPHo+rjaCze9uzCKXVUcrmwM56gIEe2DPk23HWygMRmsP9148jI5sfyns58PtZh
	wrcmA+Ay5ig6qlnnjY5wVnjiwW57i44=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=C0Fh1oos;
	spf=pass (imf31.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1816747eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815840; x=1797420640; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHkC5MAK3RtVinbsJYwb2t95KrdAJ7wIrSmM969ARH8=;
        b=C0Fh1oospNjjrgCGhrlzj78D/w3SER0eoFPpg3l0GRvleXkv2O8SLuBvrPazqM6Qix
         IjMaGrdNwUkBEYA93niX7wNupEhjqfMPFKO+J8D+t2Kb3P/a6eydKdP5KA44gMQ64n/j
         EvkgHvgz87zebjZGEySrTn2bqFHsGY3LHydcj6rXNhSeDF0emYQWLNd5gFa9+MTNDgJu
         ledmk8MCcPJYIbH6G68EqmgPj+b7tmD8UuOcZXeqFin86GhHIZ8UWMt2FmgkRiTxG8/P
         pXR0LJ6UTOvIZNX2UIgZfKLZXjrzP8q+5jQPIfNAPb3XsFaL1KUa3wyEUeBa0Pa6UcUV
         vHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815840; x=1797420640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHkC5MAK3RtVinbsJYwb2t95KrdAJ7wIrSmM969ARH8=;
        b=1+8bJZyK73yBrJ35+Y8QMNTLS4Cx3W/JDWAkKIT+bVO8pilj6nt6eph/3vKKYs0nWF
         vxiydHrRcCAaIrIhy1YiJ7gtAK377DXaVGZvqVtgoKl02/MxpZUrbgEZcjbNsJNjAyzd
         GUE9lUz3fZfB6dZ+8HBKR/aCYMWq73dhJSU9HpKbcyxgdMjiHa+lwDzoa8kRHOhy8tZ6
         A//fWCRCT5NGBrao6MIp8zd1xF/h6DiRoEiTOO9zuYQfH8k3UHTAK6Mj/H0iF362qRdq
         AnpzCZSl3S2LNFA9Xuh8ljOqbCosxz9qG1OnNhz9C05/NC7iOHz7WIu2C0MA6XNNJi41
         LUAg==
X-Forwarded-Encrypted: i=1; AL+hErHVMVXi8tz0vjlv3EPcMnBT3rGauBq/V4Et9kLU8HVvl3WnQukzc9TnxLkhbLjCD9OMumDzEgjISA==@kvack.org
X-Gm-Message-State: AB4q+uFWgL76pWuacWTag/6ceHPzkycT8ApS+RRfyYgP+zH4YS9SPDEJ
	6A5hryrTVb0lANJOOlwadbm9nQLxKU5XlXOz8V82gBv3k8CCn3Hj8JWWL+8lK95zDbSqiWFJSPF
	y9QRc3oY=
X-Gm-Gg: AZFdTZcWRdkY3pUxKpFodv8/gtkDg42SeSiOBhlfy4bXcMUZ6RzCjSdqSIwhIhxZwTN
	SJ1AauJkgg4KqjDdyii8gMOfUtcEZFLZLenyAaLjRHrtEUgmdR7xiJgoRbOvsLAniAoGVtH4t61
	msaJWMHfpyIOiLEJR/7T+lod8YDaslK7Ri+/l1uk+n/5UQN9IIonbgr0lHH1oovU71NqT65uwrC
	zo4oBXaY0FXfuJAq05XbGPELlE4MXBh5FQabv7DwEkDxHzGddCTnxLnbrGiMb1wixO2IM+2VFLr
	XAJ7VLyMwWpmsGt5pF8XT9Ya3kIwTENTPNl4Ta748qEx/ZNJ6A46l1a9Ryg0gxCGeHLdyhSUY05
	xWaSfLyCRuX6MgBFtefAzhUl76F0Snif0uXdiMEVDeoiRrFo6HWxq2mKQ1FsV1OMIa/d/WlD6lq
	7nXJG7anw2Yp/BlBHk1mmiTi00kPf3YIhSqgML3sg6pkW9xi3TIf33BsVVivkww9nFbQYqJ7jJ4
	ylvdVTEfO1OeiczG+vqhjZ5PR8KY5MqdClux02B4KFh/L3FJyOWUmVjEQJ4QFLLF3yJu1TuwxDy
	2qaow+K2N5G23S6w/tFuzHYqjnSSczKudpOP0OqFppXHlb51hytFdTevi0dooe0=
X-Received: by 2002:a05:7301:1f0d:b0:386:3817:354e with SMTP id 5a478bee46e88-389bc3199a0mr3351269eec.9.1796815839701;
        Wed, 09 Dec 2026 03:30:39 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:39 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 3/7] mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
Date: Wed,  9 Dec 2026 19:30:05 +0800
Message-ID: <20261209113010.86993-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1D47620012
X-Rspamd-Server: rspam03
X-Stat-Signature: 7myq3jnfn5epsqptfmjegitftdocazex
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796815840-579832
X-HE-Meta: U2FsdGVkX18xwNX02J1AH//fRo+2PzoD5X0r0ltXGVgEIUNSpDLSKnKIiup/AC4ibKQC2Z4gTVbsQ8phYpD88e6Q7bz4R4Fd1fKm0HmQd3GUY3QRzyz2sAis3y+R33ZDTquepoHX9j3sdAp06bxeMFys2bqHne2wKlmhxXShTy42aM4ay1QB44Vf+T/3VeV05sUULmThb3PhpBmk9mOAvI+/WM9NtSEBmlf4ecaxdSvwFTjFcnf5p6o3Ksm96Vmpieh2GCt+H7R5wgqYonv2VPxAFyBpd62Hz2TUgECavzbHJpdM/czjudMYrmDLdef5BTT4Z/VrFJWLnraOO+d8BOf/QcBWqtCICwH8YzgTLfT4rTAiGfFbYeand6s0RDBtinnwImL2H+/Hzc9ShN5ZZz0khCO0KAxE0G+WxTSy6kkgQL8HsDYJOhw1GQRoXJ2y4czbdS+Sgz79kb9/p7dwgd+RvgmwkDaIDpSG0O7P3LDh5lvjmMAKpUcPOo/Gl0x7ZxYbbblxb+mVeVjEg3dLkJDJ7KIvireeHTihF4/0HSVEyf4vqdEYpsYTpTi/r5a4GFhW9i7sEjijFI+9VO+Dxx9vWVAX3pPlmn12s2056yR5WdznlISMdJGfQKnWEGz/QTnxRfxstgZAlj5eR9o/brGHFzErYPFccBxCG90F6pM/d8tGUJIEOdIGgtVmuqqs4FENAO5oPYl1LHa6rVUB52R9jjFazDVlD5nYonsTlTBspzKSXkqbgcXbGtDCjbKd4md+n6+PcRFtPBya0GXhUDSBCxOMj4qKvIM9Oco/SjWX0MyYXJqKIxZ1uX5lqnbrcARFggJpGpXqzbX5CXuZTOYBgUhyA/mYIjjkaW3xpgryTeP3HUqh8bnqBAXk1JilQEBWXb4sO+qsC3A/HhjyNlNKiO6UJzUm7FHSFNCeI1yqaMThOmpSGPYl1pXEUeppLKqQTgCQTVmHP4aUS95
 vNCI8Mac
 IoHRPwmtmxT+Dp51LMP1Qa6ctmxNwIIqNaZVCCarI4Pd18uf3fGgD2oQaenO+1SBdxeV9ju1i0IJBvDBoptrtmOuKLl0/fy7Nlo40mf7bjm8/lUtBlF2MfY8XFsZOXNhefjS/JRqyGP/Q5FIyC+8QlZE0mKQdCfwIio/Lcyq8W1Pr5cfIA/6K15uH8RIGQVRplu/mfHZhqze2aaZ5CNOFKP6wJCjcKrxtzgRYi1OJ671XsRbJ/UyWURAoGggik5JObso/Al+qJ7qbZ6ak9Gg2AvR950UGh2G4RmXkkTHkKG1URXT3XyX8gTbiAub37pyfBAQgkJ4RA7by2Z7DHaibSTqGmooonck+4hOie07hImHfSBw9vvJf45lKOrpj3yI9Xg4n55YVgL/DtLzlG/rd2GD886ycpJVvtHQcAcucOE6gjb4e/JHuM27EnFRQJpTVcj6aoCEy2iu/gXTxUoU4ooweL8wH4dgPy0abTbcLEqjRVlT+n+VmMqjyg81WgB3/D/sEIT60wqNiSOV5fgNdUvZg4OR/Mh4/8ML3bb0JqsRJl23Ct58r09LntjbwJxforVxt4LbyM5BRbik=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The write lock helpers operate on vmemmap_remap_rwsem, but their names
still carry a hugetlb-specific prefix. Rename them to match the
semaphore and the vmemmap_remap lock guard.

No functional change.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/hugetlb_vmemmap.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index c75faf3e5510..bd00037e4d42 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -22,12 +22,12 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio);
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 	down_write(&vmemmap_remap_rwsem);
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 	up_write(&vmemmap_remap_rwsem);
 }
@@ -53,11 +53,11 @@ static inline void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list
 {
 }
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 }
 
@@ -67,7 +67,7 @@ static inline void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsi
 #endif /* CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
-		    hugetlb_vmemmap_write_lock(), hugetlb_vmemmap_write_unlock())
+		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
 
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
-- 
2.54.0


