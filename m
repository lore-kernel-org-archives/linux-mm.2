Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EE10606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=M4Pojcbx
Received: by kanga.kvack.org (Postfix)
	id 575196B05B6; Thu, 17 Dec 2026 03:20:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 525446B05B7; Thu, 17 Dec 2026 03:20:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 414A36B05B9; Thu, 17 Dec 2026 03:20:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 110A56B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:20:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A2C13C022F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:20:05 +0000 (UTC)
X-FDA: 85552777170.10.3665119
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf31.hostedemail.com (Postfix) with ESMTP id B34B420006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:20:03 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=M4Pojcbx;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797495603;
	b=aXzVu8+bPVsZB+1zkcFynwGC8ijWipjBntPiNJtrCukJbI/mm0Hk5kFmQRUkmgA3LOv51+
	4JWjjzps2/m9QMKus0GA30tHeaP6wSOZvz1v6iR/Z2qZNI0t2xAU/+1+eKsDn+OgpZuOM/
	pNuokP0WJMS0LGtRkUTbJRZJY+0KopY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797495603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
	b=4HHolHMoFsbFfTyhfO+TGi46msLGwBX9zUzxouIBoIR3LIh8ABbD94+AaKLHkoh1V0pzYh
	bzRqUg2vh/IbHel1ZuJ5Y6Ied+XNmEK6G9zz1v22jciKSCsG89pDkfR/WYxpL5IHmGURDv
	WkOd1D1FLLeq19RMlRmKHXkGntVmIkc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=M4Pojcbx;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55eba406428so6180601cf.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495603; x=1798100403; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=M4PojcbxUSH/ePaADfMoxVvSzVU+Aps8CA+lhLDrLAhUc9qI+CcSxf3qXjsnBZomoE
         i3y06ghSeHmp6WMV3lXkge7RTtQS4WfPGiJhqj0yx42p81GlFWZTUt0JTOIkXlsIB1ZY
         R6p+R/xMAf9hicsSTaGQuwwTUuN50v+qk0G899VqIHQnS7U2bJXfxQIdkNS38udyLz55
         CoJ+MNQhoneU99fsnEFMN7IobWlzB567RcY708lMrOhdmuey128i2DCmpERold0Fpx5S
         YsmnZHuQu4zkGPsUQ8sHCs4T8py1eT381li3WBa4yasxG/5nMh0DbpH+XJLreyzqkXKU
         HU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495603; x=1798100403;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=XauyRde5LJiXn5/HZePx33TlV+lv+9vpqLM8PDkAUkbjkevye+eMjVBDtsCFPZ/uDi
         alNeUQEJlq7CgdlHOVGYkPdgKZBEanufj7vc5nZshBCvuWhU5O4YaSKED/N2kPXKBGCy
         o/XXSUISxO3tDY3gNo+ohFdH1F8pWHeVoyTTVFA8Ignp2UeDl4Weuw0t6GVTPUiMPGvO
         DoGMmv2BC7BY65zHR0JsMW67hSfxLV21jIEngK/yIBnnJGKN6ZqFzog72iUOhjjI7MRK
         h63ey2vdLWzPazprekmPYGBSqJH1uJ1HyDovzZ3RxygudntNMjTaheoMQeBKp6jndrGn
         ozQw==
X-Forwarded-Encrypted: i=1; AL+hErHWJfWqD7xmZVwSSIQN6Ha7WXeaArb7DWnSbEDqRJuWG3KGENHsu57BDx9tNwqylLJxi0tFI8L0IQ==@kvack.org
X-Gm-Message-State: AB4q+uEq0zHr6sKtxjshKI/La3J1AfQrlRMSO/JeFuIbxi/Ln56szoJL
	s741XWbJzGZlL5OLmF8CKfscw/0dWNH0aI3J0pZVxs5eIbxJWTpzjHZD1fyBGROmIII=
X-Gm-Gg: AZFdTZcCtwX+fyxTAPshNje1/hVFU8qodOOEN2FpAEqL7xRwUklt7AnDYGLGX9EnakB
	WTpJ6dDgK9pufn0K6X+wrA9KIJ1HeZ0WcH22xpdxUt3goD+tjNjmU6esUD2mUufdkgB5HsfgtIA
	pAmB+S8Knhyh3pd/VPvoVBGoO6kelLjTMQvX8rIDgw2jpNzBdmNnZxfeJ1tz2UrmguiAoGgsPSm
	b6loBPPLM0BjtD5VPP/PycEOzwf1Cu9yFLv0c7OBb4V8z4Nul0916rMBVNlJqKuKrlswU1M3T6i
	rOoIB3PCAbGeUvS46FwQQCSUqhqr7Khh1uBBiB1tosJ6ApeWrR6Bfu28/Wo0F8NdumrVZSKhM/Z
	PhpmaCi4X2fBbmBBsgADOflkslPv4FM7C6+XXYZ9iwPnqt8gQOBCQcEYt5gu6SupJlRL+VKkErQ
	Gx0TWyeOAa3hQZqyCKduGJKFApaytL3Tsbq/a0z5RpY028FaFfDJTy7oNg+J6Lg+rO+2yS35gvQ
	TlNyWeaIg8+xx1VzGfD/r1h1JBozjwDQiiESs3H33Kjr5mXnt8Pu5F7ZBI7yoKDxO/SkC/Tzalr
	PhI+b4a+ma89sSCUrcUz/2O6iWYmH2eqVrAgV6NIfAgCCoeAB19Jfl9BwrwGP2D+Zoffon8Usv0
	TyeNbrZ0VvC1Muqi/Wr5XvyWhqUhqeX9XVZZ+4HDlZyDMGgD6
X-Received: by 2002:a05:622a:1a8f:b0:55d:2e70:a950 with SMTP id d75a77b69052e-56050ad3a3dmr14532391cf.45.1797495602776;
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm40095611cf.16.2026.12.17.00.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:20:01 -0500
Message-Id: <179749560111.2329398.988813997079993008.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B34B420006
X-Stat-Signature: h5eygpmkwgmsq5ryzxfq7so9wbmj6o9t
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797495603-395151
X-HE-Meta: U2FsdGVkX19lRiGb1iXXdIee/LlXMvbgPmhqgkKwEDsbDulWbCcMujXIFK8/QGQo7IYRk8kbHUhJgXEP6yi+S/SPcWLh22pSejvgoxXGQozzrpl31IbEx/ABhWNSrIBdbTQNpYLCuGw3yQG5T3CLh2I+11bqqDaECDE+iFd3JzgPatakob6m7etWJA67C67wIh2acV3FVx/xg3dzXrkqwaD+hGaR5wnYfuPLUaqGWwACJ4ll3um3D3De/eCvRsf3x9cJMRPGpPxDq6H/I5+MWElhrYlBOlk2Aq3mD1oGremLKhGvQO+sOmFVxqB5hQzo6eeiF5Pcd0VIL8+4CpwMyWspyEx4u8N0AYCe2zm1PPVNHfsw+HB4BozsG1zqhJdO2jvDS8xo4RrC+3TNBmTGw4eYoCQFnLoU/QGyJNmwhmFXnCPqOlerNnH1XC9PBqBnzO1enjzM7RdwTNRNnGZ39EoY4opVUs9EWWjm6YMyoJ0rkFaYXklxAWlEz9vKf2VO1zcCAkLU9cNiH46VMsT6a9Yo+owLlmBHl8Ync9AhXQSO8kbgNQHusrSYKQpCmQtF2eGl/85DXZWvlRhm9Dd83bhR0g6cUG9rLqgzdsCOD7x41yVqGvuWwFqhSpP+6sxaGI1Y5B2W/2pE96JKYr3rOR8JMA9h4Kll/rzhZivHsM+US7AkxZTI3ANpUbOixMVU+85r6MyiKIXygI+eFM9ihWuiowWsvMhc2Rz6pWCjdAUwqHFhad9n3wKSxRMBpUHK1iB95XMwEkZOI8QCHNqDSf3FsbLihI9zASvUkyX0xVsNDXQwIyRB5XBZslkrXZpxnxQTOWvrJ4vtYwgHNq9EPM8t/I38QgXk9ChWmx9eIwNZadjgHGH2wfXsYdtWweFSjUb/Wn5nltrBdGxmdm7prR4hpydKXPTXnIcPxdvJ8oduN/SwXSJRfBTSVEzzFOVJuCIaYRgBSW1Z5O37lcZ
 NfR6BXce
 RW1nWl37IuTUdkIn6kvAh4OONPfIbgGbWmyInPHTEMC3dNeT64uQWHWZ9SSlRk1dM06CYqPrUkuxTeHgGd1oma4p0L71MLio10gIFMzPmvP6aA02fuN/zLjAUEfBZj0z+123mWo+G+so8hOE+5QkTM/uG/Qv0pzL5M0pXfDOgGRwbJ2Y1J4Cjtc0uEpB7/k5BUOJAE3DgGbjdEtvMhb5uAdwK9L/HMpl+rAXymYq1sa5QzF0Lfchxa12KLfF4lVw3g0JYStXN0Q16I+5hMrSloIIN1TwcoOk4at/G0e4H138q3AkE4oWFR0ERV0n4YPS+9/y1LDkeptwXf9b60SBd1pHkS1ILfBlis3DQdMpTwt32ktLr0/qvGwVVfC5TiHo7JS4SIV5w5fknDRFq82+kv1vy7MdEUtQHcU4qDyNtmpS0fVqWqCpcvqF6TmsU7aEAFlwHsUUgRM4XGCClUD3BwD+GnXaZUzQRS5NQGJY5Xoq3Yy5tSk7AAkWF4BO4IZXhc2taxj1C9B0nobEQIlE4oaNeevH1hrrxxIvgXnYk0yDaadpwJXsr7vTNwLhWHzoE6frlYerDHROPBA3lpDRsa9Fhlwg5Ml/+YILYgyQjbSCTL1Oyh9eiHr6LHN0z96yP1dN4rD1IVWylFBs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_setup() computes nr_pages from the unaligned start and end,
> but then rounds both down to page boundaries.
> 
> If "start" is not page aligned, the rounded range can cover one page more
> than "nr_pages", and things will start to go south when filling in the
> array, as we would write past the end of the caller's src and dst arrays.
> 
> All in-tree callers pass page-aligned ranges. Let's make sure nobody in
> the future stumbles into that by just rejecting unaligned ranges.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I don't know the stable rules for out-of-tree issues given this
is EXPORT_SYMBOL, but i'd assume any OOB write like this would
be stable fodder?  You know better than I do :P so -

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

