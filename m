Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED615606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lkwjT4GX
Received: by kanga.kvack.org (Postfix)
	id B6CB36B00EF; Thu, 17 Dec 2026 00:10:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B446C6B05B1; Thu, 17 Dec 2026 00:10:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5A946B05B6; Thu, 17 Dec 2026 00:10:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7B3126B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:10:55 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0D0851C2708
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:10:55 +0000 (UTC)
X-FDA: 85552300470.10.BA8591B
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf06.hostedemail.com (Postfix) with ESMTP id 24A4F18000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:10:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=lkwjT4GX;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797484253;
	b=C41f+yfcvVbFLwlUXPsDEhySda7Zdq3Tp4zXBcbCWFh8KR7PfUo8JEUeal9lfpheqHjT2g
	hP9b/KJsmLLJTM40s6r/nZqXxFZJdLBfOn7OmrOWZaLlA2KFZ5SdsajLQqrf+fD0qkjLNI
	fJCyBx/RyferrtFAV8A/fVraF/YesEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797484253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
	b=uq2+xKhuWipxFOpne+aCfHq0bMVnxGa97sQG9h0p4X8u9S5s56PdkGvR4a0ysGezp/Dy2B
	reIMZ6AL2KhMHS2ZAAB1cSmqgVhowL6a+y+VwpzO9baMxJauIN02tzbBV/yIPCNnHUVcO9
	/ckGn51UgCJ3O9yI74pCvanLIRwHKSE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=lkwjT4GX;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eafee7931so5391911cf.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484252; x=1798089052; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
        b=lkwjT4GX0OrmD9LQgWXCHpy4U10VmnK2YfknZU+rtL1QzOvydJbnrXEeBDw168xEL3
         Ig33s1Igx6RHM6sgvQUE/9gpgyUMO/OVl2LAROXCwyxuqV3x7Qe05JbGyn0JuEGD63OU
         SpqcU9AFUSEJcWFl6zmq3PX8V13WFDdxtyK5Nskv7zRmLSOlbYe7UaK5etminCAM/Zvn
         flAQbq07SNnWhFjryAdgf9NhX+9O/4Z6k5c15DRaBAUbm5+p4Q5epMjF2dWw7LKGFOr1
         FzYuAxWXCNPkL5Ftqnj99faMEdwFcmnOoPgj1KA4pP59KXnCPMc46zjXrAYw+X/viry5
         KWYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484252; x=1798089052;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
        b=r9cfeAnJCBOLuTUhqBYjwOOzeE1+bEvq6+VrGvYSV6iDujQjssiJq4y3gpXzkXN+PH
         X00qXoDOuxyDKkB6TfJlbphpJHZivjkkXNVDZYYVLOKY3iLFi18tZ2B5cpKoNFIbpLBv
         2QyNikYjdCkXJk4v4IWoVw4UAGVWuS9ct3l8Dg02pEg/O4CHqseALwD3eeZw/36tWpEd
         Ek97bZXX8vYkZaBedEiVk91E7Oa/6RCRM1Afr0BkY2PoWOl0O7Z7BRySa51o8lBYS3kh
         SIy4panfUScs4rhFjot/XqyUutY8PCmfVIfpdk2rWgwPZQtHU57nMr4v9YN+zYABA7Fo
         +vOQ==
X-Forwarded-Encrypted: i=1; AL+hErHfYnoKgl741ApQW8Jiqom14rqD8HjkGIYAPNm3xmCX8lUJ4y6STGtXqTuwhr995fW4NUwIusjAVg==@kvack.org
X-Gm-Message-State: AB4q+uGzEoTgXzJpgfm3S7GLeV7JRZRNZQR9Qi021+SS+LopKrqvKXDE
	iYv588E5lxt1hA9O94Lto9vTxQeaaWkTy1GUboMLlQEj07rXthtcZvJyzO9P3TKVksc=
X-Gm-Gg: AZFdTZdERGxBowyY7JZ/6CLQ4gvdMTPPfkSqvhcMKG1ZyoLWV2cBN7x9k2AThfCELZT
	ZuFzohUKAEeTrDW2vKoagEmeicW50IxqRC2csYhrUBwkUKRvvU4GGmvXyhZvjBvAGYG/HDKITMU
	RDfNvQQoidSRJFE8YIMvoNq4Y3XoJwhCJVZDjF2ogL5Y8esIunvls44G6fVncl+sVAMxLRTwN73
	D5zXheVF248Dbx5brsepKL5u7BV1siepk1Fi30oQxZ4Xvz/JSjJeOTeYVzQZ54G/DxqbCY30UtK
	hHWtWp8SqUJwiuguYYG7fUh4QcQbxOnF4qt+3LJ8fDVatvHg7BFR1eWsowjqW8qN53XwAUwmP8V
	VoNchEh1xUuX1ejvkK4vsVByngrKjvH61FA0NXdTKTa/gOKVQpZLW7vNhYOy1aea59Dd2SyYi2o
	CPXGPd4TlCwrzdEF/yAJEymug+gTYTJ4Bhh8XyW6h+LYaN9m80gZViB4DczvLT7cRCaU3AbT37i
	eUhdvDvsVjgZtMTZHgRiO7biPPyYI+42zxoGDetQbF6fQspl70DIDAEOUvjO/e4xgMYZrMt8D+D
	umvkgObsCk7yg7+eyhTkFIEuw1lPWmv1rQI4S5CnvZGWGZcUdolpFnP6XOhc9mrrY/XJ2/TmYp1
	jTWHUAceu/2kqeDhLzuKfMVvUyiU=
X-Received: by 2002:a05:622a:350:b0:560:4001:cc1 with SMTP id d75a77b69052e-56050afb590mr9030511cf.29.1797484252066;
        Wed, 16 Dec 2026 21:10:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0a31sm36946591cf.26.2026.12.16.21.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:10:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the
 system goes down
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:10:50 -0500
Message-Id: <179748425053.2329398.16556641939539473639.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: khzww3w3cszzgfcj476xpcgsmjfxtzmj
X-Rspam-User:
X-Rspamd-Queue-Id: 24A4F18000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797484252-610454
X-HE-Meta: U2FsdGVkX1/UKuJGmfNsTPTKMy1wlctD+0dswjZNNEmvesoSB0TDjfGjYuo/W9hLLQ8FihbXwXNnZZQ/fVx3iXmCtfx/G7Js4rWS+9ZBvW8+8t/IgP1yBTC+QJywWyjwqykq0yA0oEKHvf02DsHZx8OEev17Qv0x+TauqKTjfXeh5Huu9PiXvQaZbesgnrTemdM4Ge8yXHUncIdTpa6wELSiH860GXqAiSTx2aRXoSBORDVnGhLrs7uvy0dhbihX7GB8gAwN9x5MINGN//CDG4EzeOxF4KY7+AC0BSeDqMIW+Nt3oGuqYIPMIZyC7eAGfxaeihSgXfYmOHgHmlVjER7x+YooqrVfY+qChBnTRBvPyNC5UMRaakSJiE1EIzgmyETepsmPbakvfS6FAWxAatcjmk16voWHVr+g2+cZ05xdcrGiyV6kUiU2/hbt5MMar4xf5H4rTbWxqlMMfVdo1BBNt596guaLquZMh2l2ReGRWLntT3V9D4Bnq1DVliT7SmjCY30bntJdRZuk5H4msR//coxfpDwg3hRMdzSPhICF/G2+sZyas9y3/W22c4rYQvtIZZA1QuwazaDyEarkqALF647VFm9XiWL3emq73+wJ5ITvrCHo+c8kXV/IldfBuhBTF/Zoc9C44qcWYZZW9iFs7iRceRe2Q1PMNd+lFKAfIDvM6zqL3CgkUVkqGATfgLBrnViEDVROWHcrCqryWO5wIwDJLsIzRBBE4pxOfZLSUadqll0z27uU231i8MtonL1b+JRx2MjhIsi/9RBWV5KM9k3mi3lyyNhJIfNd7Atq/WAmeySmg0+ZvTLDsPgEZ+L9VYqISAi5PF3o1qVQuDSyZkno5Pn9aj8fsSF64d+aYTA2BlKJCnkp7TyOVMFWHRBxhvRAOO56xuX11KfYEhGBV1hdHGV5xk/c/cVs+1/ypgJy1H03pIULpoEZnWz+5R/oEDb8ceH1Sxc2f4M
 52xoTmwC
 TZT8Ip6tqFC5WLosnGfMrBzz9X8TZvIK21Fy2gUHbvDRHA2bLCu4ZO25z1nUhy1PZmP9YIdrHH5uTv1QCvO0cglI0wDsdisPR55QBNp0G/M0Io3g36/dANesjcptQRozKPl1EXWanovXwRRlfb239sAhg8jhpHpPngEI4q0lx/iWiJL6Pa8bL4KRg0kmJLd50h2Kbtc/REZWJVl/mJePCuTgfBl/Y1I4dERXPfG1ZzNu0CabSZxPy3/1cNKGaxSG2mp+TtvsklaEfKyvkUAgRzbTnp42D33YMK9vKmPdfiIm2VJSJg4X+LM0glnI70dI6g0Eo5oDZdJgbFVq4NPLFFf7I40+XqvNV2pJT/eE4inv30ZBADnu73tVHgH3wIFwm/6SO+AnuxbChe+utUo2oq8C8DX0KqQ5PwXCcsXWkoHmyCHJbiMTLD832fGVrEkV3x6HJTBBlcmjWhOVrQpFHImP8bb4ydfYUDSzFuS7u2fIWeZ6Fk8UYQHr+ff/izkX2rqVzTgQ6hMqRZw+30CMBrKEVZvfDzvY7fbSZza8RCtf8kthMZmSFfCCW5Jv0xvGrHY1faomEVx88+oObHm8z3oJx2G7ZLmOsYVTFilI8uBvM3qJvMB1ula+OPoM23TR4xDMZcr10ou7Ki4Q=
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
> offline_pages() runs under the device lock of the memory block, and can
> take an unbounded time trying to migrate pages, until a signal arrives.
> A concurrent reboot, power-off, halt or kexec can therefore hang waiting
> for that device lock in device_shutdown().
> 
> Offlining triggered by user space is usually not affected, as user space
> gets killed first, and virtio-mem is not affected either, as it
> fake-offlines all memory before offlining it. However, ACPI eject and
> pseries DLPAR hotplug events offline memory from kernel workers, which
> are not killed.
> 
> Let's fix it by just aborting offline_pages() when we detect a system
> shutdown.
> 
> This has low urgency, as we haven't hit it in practice yet. No need to
> CC stable.
> 
> Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


This bug made me chuckle. Didn't bother trying to reproduce.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

