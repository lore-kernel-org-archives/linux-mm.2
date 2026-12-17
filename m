Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59B1D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=shPhOJhZ
Received: by kanga.kvack.org (Postfix)
	id 465FF6B05B2; Thu, 17 Dec 2026 00:45:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 417516B05B3; Thu, 17 Dec 2026 00:45:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 306AA6B05B4; Thu, 17 Dec 2026 00:45:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0FD7E6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:45:22 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9654A1401DE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:45:21 +0000 (UTC)
X-FDA: 85552387242.08.1090F66
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf28.hostedemail.com (Postfix) with ESMTP id AB5F0C0002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:45:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=shPhOJhZ;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486319;
	b=IEwOAtwvq5n/gjVB+KVcM1rAJ9r8tQTqquWyq+CIPmnT5XmS9hZtE+lY/dmY88WqfuP7zj
	qIeO9fkHhGJjRUvFxYSvAgRB7XW1nLGexiBM2E15hTiJ1hYx4FM4zNcOfMSnIVJPteTRtx
	XYMXZzHNLOQ94FhKD+ncIHpCsvYqXiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
	b=fQOgF0sgde93Kp1s7V4xTclDkKnOj8sOvBLBddua+hEfRQHQf027Qzp7XJ0NGTw8JLMDD/
	OyI8IXNkY4K3BaCciL6Twl41Y0avZdTer4Aa4NPt535dpylg96H30JGTPss/atqYFvUHXH
	ZAWhkZqMO2prqK/+eSRlzpcwq2CmP7g=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=shPhOJhZ;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so42702685a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486319; x=1798091119; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=shPhOJhZPgvPblJX5Xln9icxd+KLo0+kiC/K+ExNGP9JdcTiRGIQSbDRGsif2WP/lD
         hlds6yFeSWk3NAg5ATq7nH0CRX18O5NMxG2fArRfm1+1icYTpSAv8IL2TNckSXvu9T15
         rfDzsTRRcOvYXfFfNmH9egZEJgAz5BbC4yhEig5tTq6wmpaR+K9K7b9gJP8fKi6/O46o
         6juFQNxcqCQSZoG+cqaprLYYPAt/QI41yP9SRMM8ATOaWLsd7Y5DJkEN5e0UKahAcp64
         8MQJgLoqhn1gUg+8xOG7L4yYHpcyK7y1JMbitXH5Vk+eK7Do4ux9bUe5GRnT32JuM0r9
         roRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486319; x=1798091119;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=fTFo67haLTFfkVy4r+YAqwfwkVOxtmmNVJ0MXsM3bMLPSp+IfPxUhyOlfd/zxkV9Ve
         V4UrK/H8x6/onom/tofENxHY+WIHTAI4rp41DBq+A7sYEL8zjux+OH6hJhivCPwCwk/I
         PM0M7q9KxHMrmYk8dtyBDLp+vUkfIpxIhPfjvq+AGiwxY2CCIPx0ykG97m2Fa5Bhbsmc
         PiOO1EOLioy8wDnhHT/dnjngilOj8H0kaA3yAKKGzHmZZb6TncYe6u83dJxRXyXI7VoH
         95FziH8JSRLYasPK2qptFOko9SWjTutjmXhIZ462Oes27dD7WSOQNi9FYPBbyFu0jxtm
         hLbQ==
X-Forwarded-Encrypted: i=1; AL+hErGTxM8dV806tFTmvtvOjKgikFY9y4OHu+hWHtiDgn4kGL20wowWpMGF88LvTR3iMCKeekw+dBAMoQ==@kvack.org
X-Gm-Message-State: AB4q+uHi6mp2M0sKd7djnINoyCyyw8FNFlSvYmRf0qATVO+zwW9Np4sm
	Zvb8x2hmvSu0zBhh+iZOSAA+MtNqg2evoCu8ZGplGriwp/7SKmO7iDn6Nvoiy3Y2irY=
X-Gm-Gg: AZFdTZfXiUCeYxLe9jHsGsOaL8Tq76aXh9mVuPAxoW0vRw0U+O0OL5R1pgc8OeS8jd6
	TpLyp1Pc5C+yv1sce7UNXjhMe1L5s1gwXED5AIqFz+/q9XWzwXmCgqBjPbJxq1B3c6F942ilA36
	KrL9CRFQIBneLnSFVkfp1uuhit9t6I5eDW/hyejv+r36G6MYkwalpnadeRVrEUVN1GVDAoxf1KN
	vRTaCfttUUjwe5JHXAmh4AJ2O2+fxmQuxBuoMLafCyZI/EeK8k25dOZXqfY3kK5P0GYWwuE3Kwo
	47Iy+i0g8Ykij8/joURUIklHwV6m3WG9S+7xa2I/4OWIcd46Yc0HHACAS+0ksApUPhCkIhXNjHj
	VgcC1wFbcJpjRzzRr0OVVENsjya3P+52pjT8zpMTFEnBHD6efknuipizo1ixg5koZ3xS7JCCqoy
	btYM9jQN46718CDMaYykohd3v7h/sdtOo+i73LJBzLlSFFHOKNzncRxriPQXUFdBdGW2oCSt5/b
	pOBMBsU5X0HdLJ1b4Ip5d2jclgMD2wrLEmNThphjP5neTcG8Qj78k9V0yuMNCo419ZVTkaLmScV
	gJuUJl+eoN2pe6XNVvcS0vipXOSBALhGmgC38VNoRQjLQrLcJuCHZ98kxlBbWlzeTp/k70wvROU
	zAoFr0I1PEfp42qKSBGKtMxHquciE
X-Received: by 2002:a05:620a:440c:b0:949:b9db:f736 with SMTP id af79cd13be357-94f11c0e532mr114988885a.25.1797486318648;
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm134552385a.0.2026.12.16.21.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that
 get replaced
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:45:17 -0500
Message-Id: <179748631706.2329398.2388310753287058594.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AB5F0C0002
X-Rspam-User:
X-Stat-Signature: arrwfcjw8pn5cqm8j3aibouzbouigrc4
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797486319-69071
X-HE-Meta: U2FsdGVkX19Pc4jna4RmBNDckCO+XfSpXHLSxs9D8Y9luMmY5yoZJwdE0D+qqKx05ileiFQEmNk0zfmrQkzeWW0cryig5z98Yh7xJ+S4XR+9oZuJSTydFz2eVlrbzwyB+IdmLz0PhYinQ0kxs8b6S/lLuHtlAm9nlTQg0jRBYDlNcloVslGEfumPSMF4gyMCIAMgTcNlD8Bog7Ov0kSiW/IokhiSvRM6XRluBegt5/PfXntueFOxZlls93DR/YKgvHH1WH9W2pzvIQ751OTcxQXzAfrDKH8Hhjo+c984GKQZOia7fzV/fG/Dfh0RT8pHF7i70078ySGA8kl+v7pQPMarW980+hu+uCFN/2RaWIZfXRKOjo+PpTBmZ72uQhwizj1lVO3EvYQeJ2j1qIr1YW8vHKY81mdVngwf6r0TzaoX7NHDxpVLsAHh7bgSqh4r1NpO2Z4TVGts2VBeTnBGSJz2Zi7RgtSIcQrAZ+0WvVdfD7Hx0YKCAjTCCL/CujIt9GREqOaHMDz0kN3vDn9AIfvb93w+idt1l7+YtvIh8kTIIiKnHC8sy7uYJ0t0QQDc0fpII/fZhFZexkyXW12zB/g/wsmRNgXhyfzlbLpv6r0/aoaUp76peegubIc8l0o3Koo+/+apNz+yE+0hknMoPQBEw0+xTCZXWhxT368Zab7lmsFaVuzEJ9diNPw8WDkcV9jMFYoJlQmb/SgdNSV7IIKh4iDuyKHNgUwYzirdgZcw0qBJ7yDOyMSvGSwT2cyeud81yoexL05NcFMAjIsCBBhpqWL+1+VSd5pK3pZaZlzHB0hILVb41x8pMjQnFsFC4WxDvyLSmMJhZu3R9R8Ix9lw3v0J7MX9u4dQQdwozVCnRteyRIg/ea5WQCNeJnMa1oG5z1j4lZy0EhzqoJXtIwPNuvQGKbbAcQNrApj6ejJ43m701oqNRss/ZnMGsUeL6a9l/h9vhOZdUMstVSg
 9jHctvDw
 wGDiSfFtlVeMwbbQ28RfDzxOoPR4VSlSfruV317QY452pGaGdn5jqJpowgIh1sfKQhcftp1tcAT2tBX3h4GTKEbEr52QjlbgRIQQPrrfUU/r1YmZunZK7dIErex9D3ygc4TogleYAEUd6bHEZgiEgyzUiJVwtB0KJn4O87L4xaeWL4v3IiRJSI0wvhSO4t7+CmHqSwR+/gEXBiPqwqrdQywKszOIY79gAklVr1d3S3kjkXdXTYmmqg7CZmYTQN/Pd0SzMPnFWNr401PTWwVQQ/Zu+RkDRSwylKKBXkTnj9rhqVtMT8+lFjZkvTpPr+dQOS5d1E67hKKY2kAArGqcvIeSEMAP3rdFGZEXJVgkpwzeTnTVjr0DbO0Ppin2NLPUZXaoTn8GPPq8Bl7WjUBQPY8PnqB9AFXF755d4Jh8mHtGoxsG5fagXRTzwZZJugclBlEyIxpBjO6fU4No0pdt7ndONsMRiULZwV7w44WXufRdZSQyLoROqGU8mEjGDbryWq/vwIZpy96xTM1ISDtZrC0vz372yTcgqZzwSQ2T57otVpT6hAMnzaVMzWkr4KUZUr+DhZZwo4Za6wVm/lDSnWuIVsyQMe23AxgW6dYO+VPt+PSmSYa9c59dfdCMBuZwneZRn15KxSdu2KuU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
> 
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
> 
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

