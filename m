Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A08E606A68E
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkhIeypg
Received: by kanga.kvack.org (Postfix)
	id 43B0A6B05B3; Mon, 30 Nov 2026 10:55:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EB1E6B05B4; Mon, 30 Nov 2026 10:55:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B2BA6B05B5; Mon, 30 Nov 2026 10:55:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 056FF6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:55:27 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8520C1C41F9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:55:27 +0000 (UTC)
X-FDA: 85492235094.06.9DE9E26
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8740A2000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:55:25 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lkhIeypg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054125;
	b=ja9IOz6OeHKcuwD2lR23Wwws1a8plLfjdCsRbY3HBNy55a4Dfsdwy5j/9ZSgMXqZ6GJ84U
	KfduMtZRisrNH1VjwWEJHBKfbX7elDFgIspypMJbxOZuIQdd06tVze3DeXFK6uMfqqdMhn
	z6LJd7wsIDO5EBKWN6KxqEoY6+oomUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RFtCN3hBbgYmHbKXPMbh4xn9UudSR2VF5rq3RIzp7Y4=;
	b=RdkfZlMHCEXePp3JD8e+sXL0aPnNR+eoJrF4SbcKK4ZQouc6QjoosCl1OroB9u/tgw0XrB
	FteQMK1TYK7VkpZyux+zLhLHh8FouqozcgEI3usEpg+P98zPXyn9sbo0FQS/o/gaXHHHKi
	LCOiEGCHKqu2f3tt30pjThPUfPJhTpk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lkhIeypg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b945cc4a6so2226614eaf.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054124; x=1796658924; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFtCN3hBbgYmHbKXPMbh4xn9UudSR2VF5rq3RIzp7Y4=;
        b=lkhIeypgc07IdgwJz1I53nc/90gpCkZseb73L4ojV3DBege3l/QDN4RB6MtoGP84JM
         93W6UnmIlsMv76ls+Rix7F4rDW+QT+q2mgkpSsaaOvu7xB1C+Bzr3i9R4glQXtZ8TQMx
         5ff5rJ4Em7H4C4Ey+D+ILWYsYqmmxrcvNpTHEYHQ/CZc+Dee6/f/FpwY3WRh0WweWUpO
         0XM+gd5eZTi2Dwn9XibbfmInJSl32JqJjV5jjfnlqhAqpBXfYdOttLdB9C1oXIkQXt9g
         Ej0s/59ac+WUBtPN/oCGHURBmXo5JM+dNt8Ybp+ZNOmH0L9t9164c3gRGqKjQ/TqSROv
         IKAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054124; x=1796658924;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RFtCN3hBbgYmHbKXPMbh4xn9UudSR2VF5rq3RIzp7Y4=;
        b=Thti7MROZUVxwEuwEEFuQlpxVBeQslfDd5+R9/d41AmTrzoMpQp12wmdZU16R8mjMh
         VUkFIf614aAL2oWdbMspm1+wJXbnorqJ2UJi0rgC4KYN+uqnhvuiazRkbLd/NHDwwsmy
         4xUOSUQCdYFRpnHWig79s9LfTxN6rtqPE7Uu1V4GCjKegGfy9tdVX36JXmgyEGwbMbqT
         Q3bdhhNE141Whdma0sb7N5gqCyy2zODXmK24GB01uwZjiBzbe+/RJo8fnqfMB9UIFT1z
         svE1JyTebBEpwlqX2qZGgvdXJHFaBy+OQnKrn3fjfoIZXLlrqfQ/FjI5FKmBkjADQbs5
         HrVg==
X-Forwarded-Encrypted: i=1; AL+hErHOHbitOHdwdZ/nvv/4oycq7eNA1kEfm3HOVX20vKXSWwi/xNCswqH6tdivpLkBVjLc0gK/n6ngdA==@kvack.org
X-Gm-Message-State: APuU4Z+STtieqrLAhM2OOW0tDo6W5JoQWfupDbLSTbb6OutwAjgrdOOq
	piKg7I0B2X7+oJ99Y2Eqmmg1+maBPT9oPeen0oQsnGTm2B9AGzeZPL6e
X-Gm-Gg: AZFdTZdbxhQdw0s7LBwtmCtE25YfMg0kF9bNPLDzRNAvMP4tixjaevaP+D3PZTrk4VJ
	HOwSckKTE4WhdIdcxGmkAsiQv0IhcaMaxrq4T2LGSlx7+K1Q068ITjGKtQ0gP7xLCM9Ssl1lguv
	1fMwr2t8IYSsTpiD3Bls//R44gblUPJVESJbHB/NAvPZTF9CgI1h6fbZV/cJHkPqlwLMkrHSHFP
	06YjCNc1LcTwgC6r5iWgTaefiAvl2qbygB5DHjTtyn3cDyrsmveFKVFNbVojgUeoyGXufU2k/Gf
	C1PziyuWwul1J9n0uqhasyCosKXxvL/+Q22p4k1ZRaqj/ufffxY1iaFh/iwUl1B/LtpkIlqlWdb
	0wz6DiMSI9FjyvSz/d6MWBYTLz7iwj6CMPqmRtFCUL+OdG6s0t9RKloPWGnZ02pbn1D2IWnNHef
	l2nEHJZu+x8aAR6TOcO6xPXod1ge7TEBRAZQx7cbBjvQKxvcsZuDWH+3PwUJ8ZGX47Y6FkOTDRB
	xnGUw7P5GaJRSWbgudygKjnasDATdYRfyYYA9NRdjlYut2kaMPz/9bDW//PqiVCssYzHrVPqRQj
	+vhdv3vVEWDCdrNcTzkxxYIE5/cFO2t5gnQvfE3fGH8K9OMSvf0BEut9lIDh
X-Received: by 2002:a05:6820:441a:b0:6da:9dae:a2a with SMTP id 006d021491bc7-71b39571fdbmr26894275eaf.55.1796054124419;
        Mon, 30 Nov 2026 07:55:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:44::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380c6815sm22645860eaf.12.2026.11.30.07.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:55:24 -0800 (PST)
Date: Mon, 30 Nov 2026 07:55:23 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
Message-ID: <aw2cCGYgk7XnIbv8@devbig011.atn3.facebook.com>
Mail-Followup-To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 8740A2000C
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ahqrrpyo3irteujef6cj19qj1ji4n9n8
X-HE-Tag: 1796054125-972843
X-HE-Meta: U2FsdGVkX19fix1vdDT/LV+csc9qRP/TrgOODYD5b/Z9F3BRj088Sy8uSX+osC/675rHbo+pf1CP/Zh2sUgKqUs44e/FDTsA6nBvFL7mTSFF/Fn3FD71FtDGadVRITIUauLl+BYf0X11eHg3YBLtWAG81nwkLbMZZTDM2AbjShK1xAJLbrRYJN2ua6x8n3K81l+f/qdfPOYWk0wfzovMmWz/rDkmKHrFAIYLnBbN0FTOx0wnR7Vgio0cglpyR0ddbfyzkEYGtehzE9sc8HXfOJhMYO4RbzFhblJWNntM7bWFilSx3sU+BcRvDLbQLPM8f7Q5mWAzVDpHsLuYoGpmGJyYpnTHSuYeo4C4cUkVU2DTMcYmz9jkJaHG599EMyMQv46VqAyDecD+odKA68ZVUAxKlqqthSANwmqZjDAELxbdnUdne5/ZTW0DVVCxZ2HSAVTrpsjX/7LJ/2LFwmMCoQQzNBMsMPKEVY5d2iSSiQ43s4FsI3yXsf6JGfM5M87C+LCk4b4Sw2PIPK3C6Vc42f/depXY+kcIekg4qHJyr15ymxXWWjwrpj9URk/JHtG0K5kqsry/RKJ+eR4gUE7HlPaE4mqHX1Mg9U+P79RE2QnBc2x6LY8he6MfWhqSanTeSF6AeeQnx6J4nDE39z3rCBEvtPy6j9nOx6Ijc8JB0NkyT3T22adaAZlLsptlp/1DRTJFClbNgrwT0jQDSfa7CUI38W55K4Zo87PaBvxHiR3DxoXmmLCeV7gH1uxYZW40zJpD3dh93yLZRdRwjZ+oBofZ1rqR2A4Agt1LmHFrvwUF1bkaDyzqejNxUyn6B/H4gpuTYELrKe7M2T/l+aEUkxpy/AaJwtJXnO9nHrka7UxXxkF/0xQ1i5SQkQgnAeL6z/ynuO6SQTGs+vs/WSsaYtdHI2LBlqyVEI19VYrpOvv04h2w3Apcv5nMUyyIB03qUsMsi+21ygNXTx39SLE
 CI3BeK50
 Ktug2uDgRvm63KAtd7Xhg7PsQYGwkCxLbsQa9SWmE6xBIBblL922nkOOG4z85iqO+8dupj4fG4H5TA8+nCtPEXrLwuW9hBA9zBAOG9sunaEm4rS8oSeEitPbt9AuLeOGLMb7seLl2Pu84KRbCEQqTKnI1Y/972xGuNuEGVg+y1/45HYTIaCk6iaaW0ZaLHXcA3gSDHCbVMfbPUaU+282FYn3Ew3bcngLiTku98yILCDMANFgPoLY7KnE3wU1mitnUoaGX3yvJTQzJ0mm9H1T4jwUrnJU9eY0kQqN6pMzYenjswEUXGX8Q5qZRZ0HFuTr56MPI3YT8Ac9QjCMG5Wu8Z4DJGOA/epApD+Oz7QIQ3goOqPcAbYHocxqU56SPh6K7iuVUpppCarQJ8I8ePiQkOsmQjAaHKN5UxSuBz+g2MzA64Md04gLAmhd9mdQaP6qiUHL9KoSTQHOz7dQ/l+xteG+AHb6wDb1GMVrtbUOPSAoJ0k6ASiVaIkpBQpbtobsUxZgQSiWewZz2iGqwMf4pLeTJoAxLDGBSz3RVeQIilpqo1lkueL5p3Go8LJWd4cFk5YG3dYIqxWkM2iiIopcFm+T+EOuRQeP2jZsFF+SCfDhromHsKfPrBqrogCSYreihk1RWmnQNFWlYs60UWMeAWKLXP1PTlx7Uau5HCp8e3Xn4nZ29l+6lc9pH3cRmW7N2+MYHNUempMe5cQQBe4R3J4nFFBwPstuEtghiacUN0cTjGzLEyE1VdD5ZlsyyHUQC56lHW/6k2qtlQxjn/rZzlThhn8N2SH5Q7dSZVPTv8/sIg43UkEHpdX+UvQ/QsiOydn6MUfdFwkox3I4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:06:56AM +0100, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.

In general this one looks good to me but I just want to note that below,
we turn the strict slab_strict_numa into a best-effort case when
spinning is not allowed. Maybe something that is worth documenting?

Otherwise, LGTM:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> This has low urgency, as it requires a BPF program to allocate with
> kmalloc_nolock() while the task's mems_allowed are being updated.
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  include/linux/mempolicy.h |  2 +-
>  mm/mempolicy.c            |  8 +++++++-
>  mm/slub.c                 | 15 +++++++++------
>  3 files changed, 17 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/mempolicy.h b/include/linux/mempolicy.h
> index 828e7de6dee73..93ad83fe25a81 100644
> --- a/include/linux/mempolicy.h
> +++ b/include/linux/mempolicy.h
> @@ -147,7 +147,7 @@ extern int huge_node(struct vm_area_struct *vma,
>  extern bool init_nodemask_of_mempolicy(nodemask_t *mask);
>  extern bool mempolicy_in_oom_domain(struct task_struct *tsk,
>  				const nodemask_t *mask);
> -extern unsigned int mempolicy_slab_node(void);
> +extern unsigned int mempolicy_slab_node(bool allow_spin);
>  
>  extern enum zone_type policy_zone;
>  
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 746fd0a137515..c93a278d840b3 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -2236,7 +2236,7 @@ static unsigned int interleave_nodes(struct mempolicy *policy)
>   * Depending on the memory policy provide a node from which to allocate the
>   * next slab entry.
>   */
> -unsigned int mempolicy_slab_node(void)
> +unsigned int mempolicy_slab_node(bool allow_spin)
>  {
>  	struct mempolicy *policy;
>  	int node = numa_mem_id();
> @@ -2253,9 +2253,15 @@ unsigned int mempolicy_slab_node(void)
>  		return first_node(policy->nodes);
>  
>  	case MPOL_INTERLEAVE:
> +		/* We'd have to spin on tsk->mems_allowed_seq. */
> +		if (!allow_spin)
> +			return node;
>  		return interleave_nodes(policy);
>  
>  	case MPOL_WEIGHTED_INTERLEAVE:
> +		/* We'd have to spin on tsk->mems_allowed_seq. */
> +		if (!allow_spin)
> +			return node;
>  		return weighted_interleave_nodes(policy);
>  
>  	case MPOL_BIND:
> diff --git a/mm/slub.c b/mm/slub.c
> index 5c33d12470601..f970f1e5a9e6a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -4027,7 +4027,8 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
>  		if (allow_spin)
>  			cpuset_mems_cookie = read_mems_allowed_begin();
>  
> -		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
> +		zonelist = node_zonelist(mempolicy_slab_node(allow_spin),
> +					 gfp_flags);
>  		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
>  			struct kmem_cache_node *n;
>  
> @@ -4640,12 +4641,14 @@ static void *___slab_alloc(struct kmem_cache *s, gfp_t gfpflags, int node,
>  	return object;
>  }
>  
> -static __always_inline int apply_strict_numa_policy(int node)
> +static __always_inline int apply_strict_numa_policy(int node,
> +		unsigned int alloc_flags)
>  {
>  #ifdef CONFIG_NUMA
>  	if (static_branch_unlikely(&strict_numa) &&
>  			node == NUMA_NO_NODE) {
>  
> +		const bool allow_spin = alloc_flags_allow_spinning(alloc_flags);
>  		struct mempolicy *mpol = current->mempolicy;
>  
>  		if (mpol) {
> @@ -4658,7 +4661,7 @@ static __always_inline int apply_strict_numa_policy(int node)
>  			 */
>  			if (mpol->mode != MPOL_BIND ||
>  					!node_isset(numa_mem_id(), mpol->nodes))
> -				node = mempolicy_slab_node();
> +				node = mempolicy_slab_node(allow_spin);
>  		}
>  	}
>  #endif
> @@ -5016,7 +5019,7 @@ static __fastpath_inline void *slab_alloc_node(struct kmem_cache *s,
>  	if (unlikely(object))
>  		goto out;
>  
> -	node = apply_strict_numa_policy(node);
> +	node = apply_strict_numa_policy(node, ac->alloc_flags);
>  
>  	object = alloc_from_pcs(s, gfpflags, ac->alloc_flags, node);
>  
> @@ -5577,7 +5580,7 @@ static void *__kmalloc_nolock_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t gfp_f
>  	if (!can_spin_trylock())
>  		return NULL;
>  
> -	node = apply_strict_numa_policy(node);
> +	node = apply_strict_numa_policy(node, ac->alloc_flags);
>  
>  retry:
>  	if (unlikely(size > KMALLOC_MAX_CACHE_SIZE))
> @@ -7481,7 +7484,7 @@ __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min
>  
>  	do {
>  		cpuset_mems_cookie = read_mems_allowed_begin();
> -		zonelist = node_zonelist(mempolicy_slab_node(), gfp);
> +		zonelist = node_zonelist(mempolicy_slab_node(/* allow_spin */ true), gfp);
>  		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
>  			struct kmem_cache_node *n;
>  			unsigned int r;
> 
> -- 
> 2.56.1
> 

