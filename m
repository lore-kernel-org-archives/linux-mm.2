Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59EEE606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f10MZ3P7
Received: by kanga.kvack.org (Postfix)
	id 7A4636B0657; Tue,  1 Dec 2026 15:54:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77BC06B0694; Tue,  1 Dec 2026 15:54:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 692226B06A1; Tue,  1 Dec 2026 15:54:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D4E66B0657
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:54:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 446F31605B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:54:29 +0000 (UTC)
X-FDA: 85496617458.10.9D8F0BC
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf19.hostedemail.com (Postfix) with ESMTP id 3DDC51A0010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:54:27 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=f10MZ3P7;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf19.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796158467;
	b=VfUIf/ZXMvYnklasKAdYVQpi/+j9YyBj9EtniVrS8VvoVG0t70URBx0N7QMMBnAPlUG48N
	Q0+YgazSLGO1YqWt04EuujANc0aS0QRgFcM2HtTpuePvc5YXWAXOjo8GH0qT2rHAqZvFCy
	OFth3mAol+l2BCgSL8gX3N1Z/CTJvLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796158467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1ufavMMA0okZ7t8gZi2U4qO/NpKO2PyQ0oW+Bm8kT7A=;
	b=6BvdQd1WpOItzUHFcdI01ub0hCjGBOGMdxXpDipuwyTB0iqvuszMkBLs4CBIsXfqTPyBJ/
	4Ga0u3qNUNsVqXI77z7E/M3kRapzErR3PeJt+Sv5kFxuMGLAK3iVIYoL/QgImNqDo/AFlp
	/615duLlgsSu1lv/YRVlQLwJ4EkrTPA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=f10MZ3P7;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf19.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so62182935e9.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 12:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796158466; x=1796763266; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ufavMMA0okZ7t8gZi2U4qO/NpKO2PyQ0oW+Bm8kT7A=;
        b=f10MZ3P7Jh6Bodsg8IlDPBz+AXLlVPwf6Yqh7kuDVybh4ex43npUASSLHYtNGjmj0c
         NHgpNM/SpbeM/mbnKuzNTNaSbsEIHMmIxGr11TK2RBwM6YX5MYvBIZkeKNu64XLFtMzX
         fi79I6BoQiwjBw10HspUgOFCS/4AXWzJwu+mb+2ZG4egoOZ7mSrXxO/0U2byTBB2UHfU
         eb/zP1whIrP/pg8DejKXnKT0WmlqmR5cq1z4w5RA7v4J/UpOiO1Fp80r3VJH7AcqmQDh
         HElRa/qGeN0bzhvjgohvHRjLKU3BdoyoeHqI6w9iPYJCPRd+juH2ms02TiUO3tCRLrMf
         jcuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158466; x=1796763266;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ufavMMA0okZ7t8gZi2U4qO/NpKO2PyQ0oW+Bm8kT7A=;
        b=Zovy1MWYtvGu6Y4n9qYzmor9ooKTx5z1d1uE1ppLLU2oeeFtG86ZLUtv1mJ8gj61qj
         u0SZLPAWiwLP/aswsJz3nxF/vSxK1BrpmEPdFLLY7Je7+rdJdg3SxYIz0zkA3AoqEaqA
         RaqMm5QJ46I5ksXQNPU4Sy+Td7VgW5TUBKMUh1xBRA75Q38CaEZPmUwe81JcIZSGSoKb
         Gh8fiNniZ/6NS6SVPrXG8d2rEhWpBZWr390trthZJPBaBQsG1f9C6LiEMyj9a58S2zkW
         Av1wZrw+bXe1g5T4T6laKeKGYzmuG86unuQfV2KhWZ3WjFOV3aaFSbXOvSo6BKbmGGI7
         iuvQ==
X-Forwarded-Encrypted: i=1; AL+hErHW2wUvYjaBpnDdguaz45sV1546vf+T7cf2ZQDf3ProbtWx3QWHih6kHaYsvTgVB97Tf5IgGcXd6g==@kvack.org
X-Gm-Message-State: APuU4Z8N7tHR4q71LGT7tv2wzsBgZ5uQPdjvMyC4szM9w37ylKGO6cLK
	pnJq41ccTfYGNFkLM+Z3aGOA1/fx1NqalVDVGxZ/Gn6zcf/kw1WyaY8tvOus5J0o9eU=
X-Gm-Gg: AZFdTZf6D7EIXBuAv8Z9cxrapj5NS/u1ZN/ODD78oloYfzLQjiwHHeBRBkG1+0wJ4+x
	7Ev+XmIkFERMxKwglTil1LyriD/1WacUe+6FQg9D4qqLvXKoAKzD59rgf2546Ju1m4gg/1GsQG8
	XlOGIdwebZBJlpfScyk7o1N3qYFCzkqDtk4jGkQ9Bos9XUvS7dskrFnIBi4bf/+/bKZEizyQRCi
	g+ZUZIam00IMr7EYzbO7NSFlQ5lU9eFDmC8acj9Bi4xmG2U9emloenQkEIHXacBSD4smaeFa/Vf
	Y0fbN+ERAwLTgw0Hx5zIrWsO54U+PtJrX06D36QpRu/OlJMkf8JYTZiyOD5EIuXOY+8SF4rpZzd
	6LWrjDMmdTr1m91SJ43nH9jDiHEvYQ5xlXWsxg3Gy44+ybaTRVgVkMBXrRIE+iVCBTdIrjRfUPd
	c34eJ5r8iG04NFSAaGDCxGgk8c9KhqwOc0r3jP0Mva42lmUag87eZjAQLrnSZVe/UH/Yk5cyWQy
	laCFXFdHVzR8VhEhORKZJj8Ms+ZOrFvOXMPytPby6VIujUUD9LznLB2SlqzW5Gtezhvwn9/Suk0
	IWADv2EqG9iqJ6MfRwI2HvoEqRJIvfWAjmrbyr0=
X-Received: by 2002:a05:600c:8888:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bbaa4fc136mr323076735e9.2.1796158465941;
        Tue, 01 Dec 2026 12:54:25 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8960068fsm420368485e9.4.2026.12.01.12.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:54:25 -0800 (PST)
Date: Tue, 1 Dec 2026 21:54:24 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>, muchun.song@linux.dev,
	osalvador@suse.de, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw80AOn5-tG_COhy@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
 <aw6jtnFk2fZi99-H@tiehlicka>
 <3eb941b6-6cca-435b-9ff9-ad5aa044588c@kernel.org>
 <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
X-Rspamd-Queue-Id: 3DDC51A0010
X-Stat-Signature: hp8b6s47w93pqjbe11w9gapotsfqjwea
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796158467-318734
X-HE-Meta: U2FsdGVkX1/RoLVazNAquTRkrHd57zGvUqiwatEnecMIrsx4zehlq5z38IOguiEzkQHrKzHhRewE9233katIRKQUMndBDIIneXnV0DU/Hq0i+JwfsJ7H3jAXgVS6Mrb38jeVDDui4jrxEcb1s3shMUSITH2xxkfa35aEzMvtetaCC3u6qHSmJiCLDAhGDcE39UaJX/M8LQzs1z+1BM0RWW3f9ktwOx3mOkn27vhe+he16kmBiPiZ+d5tRhXydXHK3y0a2/SmmCa837WhbxXRJvHD9EoQ+seGisosH7YSKq3bX+bDI+x6d8MZnmz/A+7Tx9mlJp7BILyZW3Mvm61IPvkODA0r438jZUOl7znq/PclHfYdLIpSUzNwTT28JINphkclPUA9Qf6gL/7cqTUIRnGK0TgtIy86PZSgSUZWQ032SjSuEHomCcQRu33PSXlM8oFk5qMl6QlHF4okmppv89GM8N/+h0fy+zR9jFLSv2fxjWzb+f1KCfgNlFn4wlj+XmQKc4bgXA/n75DFJmf5Evkaqb+cPYD5DXRNtDgtmFIM9OG1H6sHhA0RNGPZ+k9lGVBYnWQAoylu2GdJxsmlmyYZecJHtB6LBd4qlaXSf8Bs7HsnbXUS0DSlH7RX24CqzpAc+RVquqCtCr9WWq2/x3Gxc4S0lzywuNBeLUfjt2MK4MMoK95wWReC7g2sBjPwhmmm3Z5q39IJBW7LvK7IbMtOp/hch75o9EsDgHXlJOWHJwDCN0pFfIf/IHp6b91XacCXCmakD84O+9UdbjDBGQbY8+nre5dpcBD0WsawX39SVLrCBvo+o4ZuV+MIgbdHcdN79Multc29aSUHlC0PmCemgS0DY9PKqxgF28UTj1wizT4gW3evmuIGHQqoflJ2e6c1oYxxOCJfHtptY01LXraH3WINWDtpI7FcB8tCKr7M6baeYDhUQ8ko9sapFM8dzmApMPfo6C73Ti+6wbt
 hSrBRexv
 Xi6z5zdUPLyvrktUyzTD/9bJQtUQVGfFQJ9UWPgYSEVQWdP8uKenPXEPOQDpmekqjFGqJFtYIv2oW6JdgwLLT2DLJfKdESf8hgJfEdPGMQtxmeUCuYMtrd/Kt4bVJSZt9yVQnRrnllvAgKkwSEbSzqGKQzbHjolgya1wIxWvSkbxlxqF4q1/U/5RkCcnSQvu+XgHwZ/F3ynrAP/uPNEZctaquYkWm8lfd1pLEiracXYEL66tBvC7Gb0xzT0JgRnXkiEIy/JBVXWr8vuPZdZe+fq7YKt1Pa82nfbxPfTJryIh17PEaG+9qk4fdheZMzLnH8V3YA/h791Rt3wTPNMJ2NqSbg5/9igdwOWx4cqnoKe0F9GNOirCGPT38R3PFpGCUHEidEFEpo9KIBzV3tKDj+Ogn/g6uJGYw5OopWCMoLkMpXU37Q6yr11/RYAxGJmZn6dj0Lg9PHDvgClG2xLXMh2ZS/YEXyfUEzvE1k68lEe5vK8lMqkitYGE9z+bTfIH2WDCvLP/E+e/Emxy1sVkYKSh00l23H7rT+SdqyFl1126at1FseFoy38dI+NmIraXAEOMFYJZmrG6tkSFsdHOvMtU/xQswbbSjWFICSmrtaDhNer8MTwVcniqjV/bDHPUX2EfSDr1xeQS2rccTfqxJRXjTUdIkUqu5YgOppPVpIeRNIFwlLcK+5SywXSiDpqxRn4ZvklB3C2DiiKM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 01-12-26 12:28:31, Andrew Morton wrote:
> On Tue, 1 Dec 2026 11:50:01 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
> > On 12/1/26 11:38, Michal Hocko wrote:
> > > On Tue 01-12-26 10:26:03, David Hildenbrand wrote:
> > >> On 12/1/26 10:12, Michal Hocko wrote:
> > >>>
> > >>> Sorry to chime in this late but I just learned about this change
> > >>> recently. I have to say I am quite surprised that long term pins
> > >>> failed on their own cmas. Is there any actual usecase to require those
> > >>> to work out there?
> > >>>
> > >>> I have no objections to the patch but I want to learn about why nobody
> > >>> cared until just now.
> > >>
> > >> I previously had reports from people using hugetlb_cma for backing VMs and just
> > >> wanting to use vfio for device-passthrough.
> > > 
> > > OK, so there is an explicit request behind that. So probably good to
> > > have that mentioned in the changelog so that we have that for future
> > > reference.
> > 
> > I remember a discussion at LPC about that, where people also raised the demand
> > for PMD allocations from hugetlb areas [2], which apparently in combination
> > makes that easier to hit for some workloads.
> > 
> > Yes, we should highlight that in the commit message.
> 
> I did this to the changelog:
> 
> --- a/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
> +++ b/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
> @@ -12,6 +12,10 @@ through HPG_cma.  Allow them to be pinned even in ZONE_MOVABLE, since
>  memory blocks overlapping boot-time CMA areas cannot be offlined. 
>  Ordinary movable allocations that borrow CMA memory remain unpinnable.
>  
> +One use case is VMs backed by hugetlb_cma whose users want VFIO device
> +passthrough. VFIO needs long-term pins of guest memory; currently those
> +pins can fail or unnecessarily migrate the HugeTLB folios out of CMA.
> +

Thanks Andrew!

>  Link: https://patch.msgid.link/295af6601ce79f2c2b3dc4352a3279f0e6ac513e.1794907279.git.zhengqi.arch@bytedance.com
>  Fixes: cf11e85fc08c ("mm: hugetlb: optionally allocate gigantic hugepages using cma")
>  Signed-off-by: Qi Zheng <zhengqi.arch@bytedance.com>
> 
> 
> > [2] https://lkml.kernel.org/r/cover.1792651104.git.zhengqi.arch@bytedance.com

-- 
Michal Hocko
SUSE Labs

