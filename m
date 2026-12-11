Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71A6D606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXYlnZ8u
Received: by kanga.kvack.org (Postfix)
	id 94DCE6B05B4; Fri, 11 Dec 2026 09:25:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 924F96B05BA; Fri, 11 Dec 2026 09:25:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83AD26B05BB; Fri, 11 Dec 2026 09:25:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 673A56B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:25:20 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF885140A10
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:25:19 +0000 (UTC)
X-FDA: 85531924758.23.E4EA89A
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	by imf10.hostedemail.com (Postfix) with ESMTP id 28065C000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oXYlnZ8u;
	spf=pass (imf10.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796999118;
	b=5iAbWT4SLYOYIXNhWAYCg+B9eXetorz96UztmQ93mRWRqUtvpZHAQoxGDmePOpwTPK+f2U
	cvyF4Vr/Iq1whEOJQoMKpLugW6k1inBbmUDbhb8gdco1vk32COYi+CXbWVjJr6+hd6p1tX
	rd8BE7CdHqYqy1q3H/PvNmRM++wEWLo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796999118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
	b=IAIAQYErLUpRq7LvHFyAbr90coV0ugec7WNYjBD5WULvNWj8aA+Scp+bEL+bRHAk9g3yR/
	cBQFz+bSOuX2q4SPzogzme8bsONvlVP4T2ARlbQ7epY5SG6zPXL4IDOg4zK8tKJvjCrrOF
	/rgNhjAZn0v7e2DJF9C9MX/EJzPirpw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oXYlnZ8u;
	spf=pass (imf10.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8470d7d430fso504199a34.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999117; x=1797603917; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
        b=oXYlnZ8uRDuBBl2lOT/S7OjHdaILCzwpaEQgRt7F39ZTyKZU6pTtVVFoCp8p0vI167
         qGej5KXA2t6BldbDGjy8Vx2IWzQDVDo5LK2g+pHOLXxWz03RxVIIgEgSZ/YWqnSxVSuU
         ov3c4l850JQNil2nCaBihNm4qlTmQt++44tKq5cUrzwWpYtOJPd+auYThXuaz7uOKN5Z
         CoVCVPRjluZHgZZs8O7yi6GpGVitw7VKPTOUhgGFn7hqhR/yZwm5AKvuZLf45x72qIgm
         XiGnpbdWl98yFLZsLkY+g9/tn9dl6vAOTRGyXeDCOZiuc4+BfLH/L0iKoQfE/dEgE/Uf
         1GtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999117; x=1797603917;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
        b=zbdHvZe5mol6CfAhfZyljQSMH0IfntdHA7YbuzjomTtIQeiLvYk9YCg5OnYA32G0Sc
         3G4/oT4dKvWPK2gqHGXpHsUOIkNQG8My7BX8s3X9e0gnGkvCSDheAZawfFexeP3THBE7
         UWOKFax3U4UwJBjw+g2qMI3ghxcr3B4T2NSv1FTE0liE4dXHg83Zt4lMvwXB/OuaxRRh
         E8/FaA+W87C6awV4iU7mI4y+1rDmOJMyuezd+h2ZIE9E/4al6GnyIiIJVBXo2ksSW9yz
         b7m1UqvV2hdOhlMXfnyZ1raVZI5pkR+Vh29cDbnoAePk8zN1lAyze5EcCDOBQh8T3vFL
         TwXA==
X-Forwarded-Encrypted: i=1; AL+hErFDtoNvOP+wLMq76fTfjVk9fqZqC3hxk/7EBmd55K7x2HpZBMIqgm36wzEN9hl8mzZULcmK5/IwxA==@kvack.org
X-Gm-Message-State: APuU4Z8SkE0Mk4XVbLOa6ecjBR3s3Kj5GuXFqPnSDbIZNf3JiyH2wtlR
	A/1ijUuIdnG5gqLCQEkOjig+ceK4IypIK70fBKBRd3ieeTveF7eX2GD0
X-Gm-Gg: AZFdTZfO58D/VszPDyu2WCBcYjwU+zk5bhcS6CfOqmE9vV4wrfz/UcfZs7dP23qlARV
	lPhBgLvNugPjx+ubVJ6IU6kBXMdTm85iP+WKQGcPNGABhjBCPl7kDN21HmimaKPlVuJAjSY0vFL
	tTofWQfABHrOu5rmmHodJACYOg0FksxcfHiuCZdpI6PqL/m2n0RLHPgcLEyVKqVhE9lZU+BiY30
	cGKvYzST9SCk6dHWJDf65o5mP2PquosDX0vMXrYEBykjuQlw7NiHHCSj7BhDVqxJCejQ7x4bNsy
	cgejhrKMn0i25Y3nztiB0QKC8bDpy57lqJi7EcWdQg9YrooSedWDavFaQT8Qs9VLi08rAhgN9A5
	mO0uQIqdGEau0BOi/xsRDI45MpPSU2H6XrOkwRarkWGNSKGFACsap2jFw2yoIfm8n3yHqmo36Hd
	feakhJspfVPX8pDI4S4AmWX9ALqkgtFtguyE+VS0vencc51agmjYuELPpotwv6i5SUAoKy6Zo3H
	VfTu5a6eWT2iuM4Zr0RrBOZ5EGNtNlZasrvwI7PRalVr1OSbRUFCvW1Z8P6SZoJqFjJEB0VoISA
	8226JI6fmEN44+yFZohrhNGVVeED9lmaz4UFX9fnqFZKh3P2aNPgCq5w5GqcX9monkp8dx7P6n6
	gNuMV2w==
X-Received: by 2002:a05:6830:3150:b0:862:a391:3261 with SMTP id 46e09a7af769-8645bef95d7mr3520102a34.8.1796999116802;
        Fri, 11 Dec 2026 06:25:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:16::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577a5sm1626368a34.17.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:16 -0800 (PST)
Date: Fri, 11 Dec 2026 06:25:15 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
Message-ID: <20261211142453.3155944-19-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
 <axuImGBdCaML7BMY@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axuImGBdCaML7BMY@chrisdown.name>
X-Rspam-User:
X-Rspamd-Queue-Id: 28065C000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 7qapjdppkgja3ksrczkepkw4snt8m1wg
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796999118-100990
X-HE-Meta: U2FsdGVkX192bKZ5yp86q62kE34bimrzfcwCNqjN/Pn1ncGhdn7P9Xd2GK+/21q6cghVdXAb9pAiZhPQoiLtwqZ8V4Z/Ln/o61whU07ai+8L2iQYA0iGg71VWgBQu3z9F0iYSumn2tEtlgWd0ENCfK7lYGjVhUvB/VxacNVudLgVrcWL4THGprBsiDq8skUPFoWPtf2QOK+MrjhMuBoFowFM9oIZfs4pF2vB4M25Nt/bnTu/5Gy6bHkUFgp667kNVXXPsa2PJ8lmzE6Yg+n1bAJvye6pv9BBp/dm0fbIsFKLEH4HJvcslHLRMseav2cUNLldKpfC0KIOIbaoO3cyNGSfSLznbLW53Kw4Clx9SvjRvQn7O4q4+P/7dg9dR+oZiZQwEU5EpGJbCU+OcdL0WWVeffZpRV97zekFtzEJ4Q7t80px9eABzt6DjQ3HTogsoOC9LkanZlJbNKYnXkGkk8BncaSLEYc+fgmKGjW6MhMQnKbPxywHmJFRSqnO1hvKaEu8HotSqadtOKf6Ypthx2YfVltxUS95re1BJzApBt8A8dEMudvqtkkBxTe7CMriMcmysSlUVVyXl+yKv0Fuw152tzMSmzEf4vEsDM1WLAsO4hAiztIMpyccKUTi1bTC9o9eiRKKavNMWWV27/wiTFJfB41Qp80gvfgF6dwbILg1XkCIu72YuCFpBVX/7ACxQw29rcCaRnIHKH9NkWr2RNOJ/+4gXTmC1O3e92kvo3605sy5ecKTZ/xBMik5uKVH5NsP4sVIHEkULqIQVXD7rl2xweFdHOZhz51kEef7NDWj2Lhy7ZcmTzfaYyuZN9fohsuKhFmEibfby6fDjPuSt7K+ZW6JmY2JxACCcvWx8ilW+4nIlclRysrZ3WL3YW4oeXIAWMva7WWmDlzJpNPkURW1BGns8wdM7wloN5EvP+mYgwgNR6fwHzPLRagPziJPwHb9k8I+c84j3mndaf4
 qWOZdKfm
 Y8M+hn9s3bpP3zieilaOsCJAPLvCseaYGfPvEyE8BwIhfJwKZEWeG5149+6Bw51z2o2DWEq+sQnq07HYqQ9214Klx1TNJLqGRyyr25FQq0+eX0zkslyB0y6tjBETFfwUmPHxz6OVILU7r4ATenTRL0mnR6EJMoh2986lsuZGu8tcp5jX1kaUTSgEG01DmywpqFVIRTAjnKRgSwLhWb8D8OuhVzdkzwcw++Bz9dEmW8GSrAMqnnl66LMFSPRo3EECnxbZPiU2phEF/rhl4cY4iHpoUYEHkLAeFTU9z8S1+t1pSEw3te8H6wewyiQahUthWLEDJckruE19Yec/zW+otrvNKsGZDmkyU7PQk7wbD3upJF9aTy+6saDd71m6xGLXeQRPGCQVP+oaql8WCWDr4khjmQHb093z62NigTZHdm2TbhSp7VCSyeZpd6/edUqPuBHhymoyqAPWPemzzWSLdqZuR3jgoz8nJ51lhUauWYKv5LevkFfSrHP9pEtRdcLX7oFK+PHoytEGlTA8mE7uh+Qs78dPYvVb87Dj8OjCKejbdECnCfrjolANXZdJl2kMXMQsWk5MDcFwGjvDMDTsIJ4Qzj9JfpFu+jt8639GV5Ids6FKQI0A1+vChz2SdCSEegMWm3rrdHGib6ZJwswHzJuTpFOKh4mwEWPl+80IC31Fw8mSxoY/RzWewwQuwNtvTG0ozY1TavqEb2jLKoWtKBEVwhceRcv2iFFLYRKlAwWnVUfmqzGSn/I0R4QFH1D0oh0vS2CjhY7NBjShgn1L7R38crQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:22:32AM -0500, Chris Down wrote:
> Hi Joshua,
> 
> Joshua Hahn writes:
> >+	/*
> >+	 * With separate stocks, raw memory can exceed raw memsw, so memory can
> >+	 * fail first even when equal limits leave no room for swap. Don't swap
> >+	 * in that case, as if memsw had failed.
> >+	 */
> >+	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
> >+		return 0;
> 
> Not that we care much about cgroup v1 any more, but this is another user
> visible v1 change from the separate stocks, so it's probably worth
> mentioning in the commit message next to the usage_in_bytes one.

Hey Chris, that makes sense. I'll note this in the next version!

> But other than that looks good to me, so:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

Thanks a lot for the review!! : -)

> Thanks!
> 
> Chris

