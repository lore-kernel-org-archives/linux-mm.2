Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44E82606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vx3Xjxp5
Received: by kanga.kvack.org (Postfix)
	id 29F3A6B05B9; Tue,  8 Dec 2026 20:10:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2762E6B05BA; Tue,  8 Dec 2026 20:10:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18D3E6B05BB; Tue,  8 Dec 2026 20:10:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E82C16B05B9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 79E96A0278
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:14 +0000 (UTC)
X-FDA: 85522663548.25.8693DC1
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf17.hostedemail.com (Postfix) with ESMTP id 974A440014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:12 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vx3Xjxp5;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778612;
	b=aJ39cJZzpPQXb0M/Jpk0GXnb7Bn2U+cleY4H/XZ08WiPJYuybSc78D8hVRfMoqo6bZyN/M
	RmgWJVR2ME3yhm7QRUCR5/PuLQVeBsY5JjjiRfFecWXZzrxbXr6QWxIGTqAkRXysYmxb8Y
	RsboSHZ35LJttP2sAassndCSi+lxftY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
	b=5K1rACwV0V4Lb2vYwEdwHXkbrP7WJ1vJEKHLLcfQD84Hj1JSwla7BL3I8Tq2xzBbGoYRdA
	r0kLQVAeD8D2zjbDl70vmqtdGIeLvDbf2uqSRvvQZa+YxtbErGCQw0nA9zDN+xWWtalSjO
	MeDpan8cmtPSNkNWigbuKe/aR5kLzQE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vx3Xjxp5;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b335eeb340so4236047b3.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778612; x=1797383412; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=vx3Xjxp58CgN7ypUeqH+mVoe/iKZFlQxmMMEFpk49faWnxbdVMAw0++QJ2UX6IxUqg
         Q3cFNUoDsMrYatqbiRz5WbVodjm02PoHzYKbMatz35j+DlX/sSZx/ET4a7kkzc+m8cDK
         WliHH4btIPdFP6Xti5S7f4xKEq7ey3iljkNMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778612; x=1797383412;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=AUPrMfJ/zNVbxmEc8sm0eYJ5jJCiFvtyFuRxgda7SeZK6i3vuLhS0wMPFpR5GjVoou
         eX2vwdaPGE8ZU9XVEKhmNyKafpGIx561b8naHFDHaNGlc+zzCAFzQy3BPErwIx9seRtr
         dYuUVUlIYGcuj6z7OVcU/ACCCYVrkDUH1C8nfIwAP3OkMtl5oLROxqIZhWdljyuRVybY
         E5xZeij6IHR6rJfrzKlasFURDJxga4b+x6yNcuomXVcijikfHJJSGuPI9KgW1LAOu+qi
         hSP41TAdPTimhgHcjI9yPu9y8iGCFJWdDpofzuBfApqpXTSqH/t5xv4q9KL3cqlr37fK
         lXOg==
X-Forwarded-Encrypted: i=1; AL+hErEyooUj2kurFZ+44u76lKrCGbKEHabY3CC4ZZOFwnQO7yPnM/J7NRrelYZoYnWZjxGX7BuQKo1Cvg==@kvack.org
X-Gm-Message-State: AB4q+uEu3sTsorDHxvqHJcd/YdAOsSbhZI/AT3Kw9v/N6xFJMuS2WwR5
	GAGvOsAeOS2HdBmQvFBQe0l7m9+YTFiY+AyUiCDTElrhktdRwo98e87kkpMIAMlss5g=
X-Gm-Gg: AZFdTZcyI5YdnRK85Mpi36Msfu9ynyQvRpgkBdyNwS7xwKd4gR2beRoCG4fincLIGh/
	L1Hp5cmjTCr9VoNM3Z3IxDqHAUctF3WE8KcfZ+/QFu6mAES8u6YxosFDkwyq8OyKYRwiWvE639n
	sL3BUHLTI7W/NFN1uXED2zEZSJBCaXJ4R6os4bmsud75UcfqvQ6JhTZPrvKoc0fpb63YCstmy60
	GiTChNIBNd5fvPfzJ8GIrrqUbWKZEBv3FI7lLnAs/u2Ft2z55/qpMP2wx/84QrfeXpcPhiQqPIW
	+BOgScRHHIwujTd0ftUkSU9kSSBtF8nKan4lunklcMVLWhFDcBdJ32NLDgGGCZeDtzWOlnZH0zi
	mfq0fhEbXwx/jmwTclgMIVf5QGEFNB2Ptnj7CzIblGjNWW8N9JEIFVs3JEJ9loy+cM2uva3nR2q
	ztvoPzO3ymr2ubWJ6mSGTMGw3zqJ1qcf/Yd2R3R7d4T0g+yaj9z1/rc+WkTahUYzbo+AZ+xyMRI
	jWU18aDqNw6Z//CGTJfCAF+ZgD/ExCQWLIMTpCFaXgeCH70Ze9+Ylx+wkBq4snNkDFFa7r84PBK
	DYcP2sNL5Lijyq7mqfyJ8SVv42lNeZZB9nSLxPx06WVgvNiOWWDnA8eJHgjHojNelmZ2P19WCJS
	t7vPL1p/L8hZ5P5LzSG0yeczt0I9CcgGI2HDYWqusWW6lpdpCr71XAoNdQToSmgDO3v7SVW3ojL
	fkTCLzsaTbE1tDsNSpCtdXM0EVQIVcBXafKUyY5N2SR2TrTp7MapG6eH/aspcBX11KxLnUak9LM
	Dh6i+xCg3/e7A9wscE=
X-Received: by 2002:a05:690c:c50d:b0:8b3:7782:675f with SMTP id 00721157ae682-8b735b2d971mr3917657b3.66.1796778611592;
        Tue, 08 Dec 2026 17:10:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm3556867b3.7.2026.12.08.17.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:10 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:08 -0500
Message-ID: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: ng8d6c9o68z71bkxnegruztsozzhkhqu
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 974A440014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796778612-379273
X-HE-Meta: U2FsdGVkX19Lr1MmdLcwFNX+rAL7lSthW+8uSxIsKZZKUQcGWS4JFQAkzzmv7Jj1MZSsX5MgDgVudbijq8yuwWp+2/0/ytEB9MW2af1XehJoEeNlf+hj0dv3m2OU5VPA/9YwCixnGkPeKO/clJjo5RT0aCCFRJCj1BbeuL0LXFILMeGOjdTBYP4knHykChL6OpNDfDoozJ+mFKDCQfuLK1XONPGAdC9ydE4a90IAHxeMbQeBVWC/lY7joD+12kRQomArwxlBbTHdCCppcKEoyXI1ueTM27nkjHzyJKn4eVPGswBihO90Qd5ubMqVrRiLlHT9tFAlVp/WEkBQcKjTs6RckiDODW49sfgceuIV50bl3ePKRAr1k01vaaxd2t1bqGDWjTYN78y5DFC62JOGsYSpwBKWK6ABAGMshVaqtAvI8KM/gR0cb1jpZej+VK6C6wj8C0S/HvhKYhAW3XtLqq8NbV+23vuHp9dMrdmNRZHO6KRX5SkGwjfWPZp7H48hIsTmNJrKqyeQ2FgqzNRu0q2CmX3BKPFO/Lu23vEzJczsTzyABPMI3rTY/fkbvGLZUfyQYlNCbnGCPEu6l1/fjParQ8JpswgcxRsPyE7qyc3toma5Qj0pzs6eD7mM7aO4I4buF+Te/uokp5is8ZQL6U8sAXRv7+oPWiYZKyIN646kirRm9BHZIpAe5Uax3LCkgfBZ5zBt1oXdB7LLa6tzZuWdSb7ShGXzas/3uIQC8OHbYNeLraF2tnnw8XQDFk3iGScbL9eS141+VYiubI3xDjkrJEr+mfmE7t7cYsF6PU9Jw7NwQJ/VQmKBkvMJ6NZwJgTsem9w30yIZ9YsmfQM3t2jYwUD5Kb4MoDjsjl9JFHN1xkqgzAYLSqcGi0bYPdDXRdGswNTNdYeYaA/5Q4ZYrjgi5CU8vNelOJCDpYcCsQgo5lVX8oh0L1+AksSEvvG34XRoLiU3iQAHwwA5F0
 aY5kaax3
 GOyM9FugolU46QHT0PsWC0GtVm6Fm9SQlJHCOZRJ7wvIvOdbX4tkFZyIDJUUQTzpBcG9gsg11h8GjBROlzFHkkoQv7+uCxqPPdURBhXqQ9cmXk+jrhZniCTTJuHvij8LHzIEyzIuiY7UOqoSHHGbYjsGCeiRHdVKDYRk/gqIr/IKznU4mczWPxyk6TkzfFOXOTBLR/H1rmx8yIxqrIA0InxcxM8WFBGdzku7J1URqZwc8xYs1q5BKHIdx4+8QyfHZMQx4XneIfhGEcDRO6IeELgpg+gUQi8iPmK8yPB9M2SDxyFfHUpj2znB9VsQ+CNNY0UAceo4RHzB+Oah1J1i64Ktby0pPN0VZdI34nURLAUn94yg96uVt5eXPMSO01YlEp1KL7KLgNU7UuDQEaY3H01gUXMeXL/gpT7U8BX+dC4mldlNUsTKPKtArqXzjBwjVk5QXxEDixR66yJujrYieiR28GxH9DGX5y94+lL7Lb1X0S2DZKfWc7f+xFysBRPX1wIYBRzXVCfrbdXrEJ6qGh6PLbShjgCf4Dbkc9/HldbRP8t0cUcqf3Izj46UwB0B1AJa6zCUO1Q9Htuh4cHAkz4bcXRR54O47+Rtx7cMH39DeGTckONafYcBF0uhH5Lb/9r8ILJLyZir8+Gl/AFurgrPdN9NqValDPrK4opmTU72FSnDfciX7hOkeJElv7a1Qy5TjczOZ7xYPEAXySaIw/mE5j1/gB4VzrRfAgtjIGf2zae3LGTkxVNj3r/cACH3+xZFIhkhHKlhp5qQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On every call __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
reference on it, go through the charge stock, and update MEMCG_KMEM and
the rstat bookkeeping that goes with it.

Now that the objcg stock can hold whole pages, let's charge and uncharge
a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
freed page leaves its charge in the stock for the next page to pick up
without having to do any memcg lookups or twiddling.

When more pages are allocated or freed in a row than the stock holds,
the rest go to the memcg as before, except that the uncharges are now
batched.

A slot that goes over its limit is trimmed to OBJ_STOCK_PAGES_LOW pages,
so an allocation of more pages than that would usually miss the stock
and go to the memcg anyway. Let's keep charging and uncharging those
directly.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 770153e99a48..ea34eecfb055 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3343,12 +3343,16 @@ static void page_set_objcg(struct page *page, const struct obj_cgroup *objcg)
  */
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 {
+	unsigned int nr_pages = 1 << order;
 	struct obj_cgroup *objcg;
 	int ret = 0;
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		if (nr_pages > OBJ_STOCK_PAGES_LOW)
+			ret = obj_cgroup_charge_pages(objcg, gfp, nr_pages);
+		else
+			ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3371,7 +3375,10 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	if (nr_pages > OBJ_STOCK_PAGES_LOW)
+		obj_cgroup_uncharge_pages(objcg, nr_pages);
+	else
+		obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1


