Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82C78606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q0i+L3Fa
Received: by kanga.kvack.org (Postfix)
	id 9BD9E6B05B6; Thu, 17 Dec 2026 01:20:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96EAD6B05B7; Thu, 17 Dec 2026 01:20:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8361D6B05B8; Thu, 17 Dec 2026 01:20:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D40C6B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:20:06 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C289380203
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:20:05 +0000 (UTC)
X-FDA: 85552474770.30.A87AA61
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf14.hostedemail.com (Postfix) with ESMTP id DBB1A100013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:20:03 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Q0i+L3Fa;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797488404;
	b=x+djHIM2HVvE8RCq26kShALkuWWGe7Pq+iy5Ku++f8ErboqzMRfMhlSvIRcqQWFBMW6zgB
	gDGd6EhiSTH9g6QuNmIZVGRL+JkGws9oK31qer5i0ek5FphFPikRMdYTRSAYW7lt2LEpD9
	XCMyG6FdxUtmediOps4Pgxxr1alG/Ao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797488404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
	b=3dErcXEMrwC+UnqlrJBssQzpxUnnfdzrl+BbXkZy7/5lcP/FBpoDvVAwyZhHOFlTFROSW8
	es4KaHRKI+aWnJUqjJmh4YnIiuSV550vuacYX1DdvxwQkcFplD9sdm444eXwmW9CjAJcg0
	C9vcthXha/fL+hLldMsbK5yy+6Ty46o=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Q0i+L3Fa;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e717f7c9fso5055021cf.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488403; x=1798093203; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=Q0i+L3FaMTv3A3jPDdWRF7X5PY2Fx4X46zvfEzHvq1EcKgjm1MON5nb6CEi0Hl3LPx
         IthIEeXaX5OTP/iomtpPem8TLhXUIeAcQ0nHhh8TidnvowVtUohPBw9FcAdgxLO+Rpy6
         KcoalzaPEeY0W4DO0K3Cjacxv6w0kFpbByRG2u9L2/9bdq3FZ1wdrlyEaCMhKS7qf0D2
         0XHa4xLPWOO4wthniGN1Z3NuC5JS5TYCpRWqzB20030GLjZ0QTchjx4A3OqYFHLiCaif
         Xhoa4Azvvo6d52MCwx3QUPtEnCBiL5l7bSINItAR68hAE9EY9XGjzqU6Pc0uQvJMuTXf
         Y/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488403; x=1798093203;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=HjycIVFysBJr7L70FXDNQJqguYGCQ/6SoB9Pwsi9aabfaF8ov9p1lXZU22lieGETRE
         MtbSBPoxk9dv04rxb0DtgY9PhvBa3A0MdDNnv+SxFounKsQjRX5gyXbnwJPmRPp01RlI
         6rHMYM5XfFRrRRT1MRtK5zZujXoEDElUdZEso3uFy5crl+qYXvsSbmurZEc/gDgH5a7c
         T+uO3zwufkHy44SR9M4irKIm2/cWrsejByydrC6JgWILafR+0XnXgoergQVeGuFeuy3l
         GSQnWKVLSXrty+nwPbPyjz/OisjmD46CZzZ3vRuGLErjhrIcIsLVD7VDCHD1jw7RkUb9
         SmOg==
X-Forwarded-Encrypted: i=1; AL+hErGTYVrjRv0kME4y+7NCRow81hGYH4EctoKR43gEa27PKyZEmk3SKJXPSckkt99MsuMyODMba5tKUg==@kvack.org
X-Gm-Message-State: AB4q+uEBQi0NwOiTAP9dchBikqbCswY+qSCi295vQlzXQ+YJcoX7QuHs
	euzC4WsNTq/zhnV2wgMRtILL3AZXC7CM2uXwOe5eKot1YMI0xLF1zKzJVMFNxZoAFtM=
X-Gm-Gg: AZFdTZeKuYxZvYp78xReWLYnnitHVsdNzufk6wSmodFZ7v+N7q0PX8jABCTcLQVGxJi
	BhW/OsY3JqxZzPqDGSygjrBlsyHKEL1zj/GVg2fzD9BxxqglnUoqH9BBthyA8ehbwxASGl2Bds9
	elx7fsRWDmjm1Ozh+Zl5qiMEkiLdHt4V5S+U9gEv7g/FXo5fIWauaM6fwoQokKMJ2+Veq/RFF1j
	LzJyUY3G2BVHofNM8AQ1FfmUaz+lgRwevpAPIzof89UXwVCMIsa1lyAvstX1dEUE+BybA9JrBcO
	7weIhpFcXFuQWcuBKQAMGAhwledt8T/Ilx51FxdXWZXIODIfiWMuDw+ce1/kiYpuKihgr60BR0l
	hujA9jt1PA+vVtUItqRbxz+iTzbRt7AB855v6gYReKwBE05kUs/CPGiByP6Y2nGzoadMrz6H8JR
	xBbcpi3+oiLffNqvE5Q27g/MSejab5bnC1sIb1P0Ni1VSeKrnKQGgcZTZlP+IO6cpuZZw+2SSPw
	IS0zvpySQ2sxX+N/TolLnqLOGpaIIlE9T1C85V8QGhbjynoxSl113YoNgDE2SZYc7/xMNx94bBU
	fjQFdKm1JnZ6tCz/hg0VpD0IZBmslE8F6x/WM4yZAj0t+uQlc17jgeJWiB2jdRPeBT92aCAVRtH
	8vvRN3DyA2CrszOt9846ZRkmGnIg=
X-Received: by 2002:ac8:650d:0:b0:55e:e89:9ef3 with SMTP id d75a77b69052e-56050ae2883mr8413071cf.55.1797488402868;
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm36824626d6.16.2026.12.16.22.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:20:01 -0500
Message-Id: <179748840132.2329398.10969343167292660801.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: ihznkqzdynt4hf3h7mcj57mzjw8t74bi
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DBB1A100013
X-Rspamd-Server: rspam07
X-HE-Tag: 1797488403-302986
X-HE-Meta: U2FsdGVkX19B81BFC1i6oD3HtrUDzNMyN74GOhlMSLz16WEQ/MPJpwE4PdDACw3PgqziH/AHzTo3GYtLmlig7hPTIj5UrDJEAs9cWfSqC2oKUMOacUNgbt6x6TcfBwz9eEF55a3gpneCkfJM+34lLoJUqmpyjC3Gr2JkrfUwzadN4ZP1DBedpAWaDx22X8wmKsWVd8nw63IXIMNLN+250z6MHuBzw+3MRUsZVIRoEmS5qG5UXqBruFWt3EyIxvKPC8V/18Sl/8VuzI9vT+hlt07UoaYoGN21ZSWHaH/TKHMX90EXqxYquK402dXkIsE8B2H1vGdkA1TJjtBzPU79PA2vYIQH2a4/2HN0RMW0JZx/serS/QHScoJ9Qgbd3sC6FkjmkO/i3sSTpXbVnFMDec/xOdiaKPbsAb8Q4wUVA3IZhsnA0hvSyu9gUxl4S2QcQwNYvm4V8vt1GY8uyOOB+V5zgsTy91XbhZUJ43vBa3Eqn6But/Nym6MaJ/fuCFzbdSiej7D4mRPvAJ+osbP0rHOvFaT1l9IKC3Qv0DEBSRYsSiBKqCXJB4NU0xWo/nbYa7W4k7P6H+9AATSFmCaNgQZNpnsbtNi0cdqol9himZ07AO5lgQQ8ZfD4q7bY18jDsDexJ7Rx+arO2SueScWqe5fRqNbaC8Xrv5aeCpMlSJ/lCVUaRkqBOAVIcbQVpIDUkjabwbvW1XWiuE71OJUKyvYadF+7JiOqwK/zCG9R4hN1iNZA3iv6cA0gHmB/cSfAXGk78f+7R2lSvI2JDscmBZZHHxICOlBaeoWiIGncAhR/Jb2GUec2RL5dKYgFG9r35NlTeOdRyElEfK0BlavMsdLbkFGHswMyR62cNJdC2nmo3M/4ulD6tnAiju24r98vlPfurfV1LkzbAW0EriY51SecAufspLdSNSmQZzKoG12pdS+Zd4rsyFxFxsCalEXpfBkYpBIW9qun3kIh01C
 6F4ZKk1a
 5bwlrPeTbVEuAz6RtHEoNlHJfGEVaG/YSHqsghAsMjMwkk0E1XYPsl+tVtj3/oyO5cMjictILiYMoDsram0fm1G4m7IW9lEXoy29LW3mmbVoJrsmkvyFAJHbSkno8QcLg7Ymuvpe6J6ZnqPuzYVanSB7xjyCa4hqm73AdchSHPdwJWbdZ3hLfI/UQ7ZLRDZXGvxlPtyC2ZvZGi3c6CpdnOPg5cPzO2uTqvAoG84dz6Tf6YL5R2/GLLXiDLmObybgInNrfQDxTOyyN9IdDp0LPkSikNvt/vjmIlXsgrFOk37vO69KgFvc2FuhQz9+1uOJVSEDWIIE1ASTxp2xRA0SfjXVocs6uLFpk12rljzY+MpCFReCvgloBGwDQPcEfCucgJ36+yYVgSvp72Aqz+gr4zjvUuELFMl2WRXd9ONDuWcmulHuq1U1PZnIEFFrlZ+7dfjFIv7FXaRvr4lRCiZGYgE4P7dSrbgGK0yzWFQKVYiFy1+2Kn2EY1ZfV/y8SDpdF1VaXho/mP3+27UvG3z+qoLUaDK3hykna8H6lR1O4JDKq5WygTetZ7gwIY6uFCYFondQq7yikdxsl+8TwtzBUZS9wWculg2xVwhlXKyqUMX2I0tjlXhq72f3ZccLazfmdGdb6upWxRxRh46A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When splitting a large file folio, __folio_freeze_split_file() drops the
> new folios beyond EOF from the page cache. As i_size_read() cannot nest
> inside the i_pages lock on 32-bit, it reads i_size early, before
> unmapping the folio, relying on the folio lock to serialize against
> truncation.
> 
> However, i_size can grow without the folio lock, and shmem maps large
> folios across EOF. Consequently, a task can grow a shmem file through
> ftruncate() and store beyond the old EOF through an existing mapping, or
> through a GUP pin, while we are splitting the folio. We then drop the
> written pages based on the stale i_size, losing data.
> 
> Let's fix it by reading i_size only after unmapping the folio and making
> sure that nobody else holds a reference, so nobody can write to the folio
> anymore. For that, we now freeze the folio before taking the i_pages lock,
> like we already do for anon folios.
> 
> This has low urgency, as it is hard to trigger in practice. But do CC
> stable as we can lose data.
> 
> Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

This did not seem hard to trigger, i reproduced it on the first
iteration of a (somewhat contrived) test purely in userland that
raced /sys/kernel/debug/split_huge_pages against ftruncate() on
a highly shared file.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

