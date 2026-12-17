Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C393606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fpAB/jse
Received: by kanga.kvack.org (Postfix)
	id 517356B00EF; Thu, 17 Dec 2026 03:30:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C73E6B05B1; Thu, 17 Dec 2026 03:30:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 390296B05B4; Thu, 17 Dec 2026 03:30:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0A92B6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:30:25 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8B3C61A0234
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:30:24 +0000 (UTC)
X-FDA: 85552803168.12.112AEC8
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9E366180006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:30:22 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="fpAB/jse";
	spf=pass (imf16.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797496222;
	b=6JjeZbZKX44TGnRe6nQhpgu725Dt+4F+iSUwI+hJBXtct/6xQ0TxYDOP/wtPLDMmHnfrX8
	llS5W1QLHqV2SM0q7TORSl09gcMstJuwLKsZ6f9uLUAyetjZ3YpSlkSH8lt9EkA8Dbh4KM
	WtlMSFQMV/DkTW8DHSBVIqMHrgTn1zU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797496222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
	b=Z8WIqEpHtT9R3xPu+1eW16USu8WQVExH/dtzRzJrRYOlkv29QJiwduc2KgS3+iuCPyreWj
	5NWjqPVHUC5687eYM+gUiyLy/7h9v3hmwI1BtZOyxQU/hOZchK3DVVWR0vXV9+zR8aWvcy
	4ShpiZZIUdbjMCydQLcj8WyiOhwC8tg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="fpAB/jse";
	spf=pass (imf16.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-53644ab1f7bso4961211cf.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797496222; x=1798101022; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=fpAB/jsezF3JtiftRwBw5VDCn+/3pgsbcJTmD46BaL4Md6KKZpW3MVnOCs5BDEqH1C
         +gFGDjUXmuiZs/CSziwMw8YBaJ24WiE7LozSH6vkmE4Pl7R8cTRkerupeHyCKe3tQyn3
         wmGv0u7QjUWwXbHoJFXLKcx9X6INFg99C5Vd4DFk+8l8Urxy9QdjjiMTLUF/p/8k1pGO
         F7N0R8u1lP4OYXYEzeRE7YrDdLYouB6EUR9gm717xy/bsAaY1lNXkMGReWBmtXe9it1O
         tK60xddUavw43AQZmJ9pa5GEZhRiZ66CicUyC+YZmtKAxcR8UssnDz9IusFxFZ0IF2QZ
         Pz3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496222; x=1798101022;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=pw27WssChdvCb2yJh3NczuQy3DIyHwgt7JgrTKmDDk7dnh0uWGqVxkfH15WrFmy4Ye
         LUwkywTnIfJr+d4KQNqHgEPLdlHJHVgZ1cfb616V/QHijREbaNkgnc/Bw+E1fZd+42Na
         uN+elbq7EMzK7ROqq3aXVfpqKB+l/0xfgwbdbhORJ45bBaP88JJlpJgYenKSgUBBRIjO
         m2kHejrCYBJ3iMp1xUC7RKqXLiraBCB7U1jSZAy5zkyuQZr4ZyWWNEq+tWA6QdLFJ6G2
         2jjZo8ZGXfr5BJj9vEt7k10Te3BxzYq6KUwpRbFu8B1cM7z2SSMlVclDHCa8aMvSxIi6
         H8tg==
X-Forwarded-Encrypted: i=1; AL+hErEYCBEb/mCYyvq16mOPJr+lId5Bxp/agc9ONzcTnT54PVgb5qCHltPGZI6icqcBVxItSQQU2MOnNA==@kvack.org
X-Gm-Message-State: AB4q+uGQu8afIl/NW6s+EKzZy7kbA89pjd0aSBew8U+3SpN2UsYF6Uis
	q/QhM9bFLxSyhEYXz6fP03Vm6Z9FVPQv9rEVwf3xjsBn8Frco+JI+1ZgtJ+emnAzwYw=
X-Gm-Gg: AZFdTZcG+tA0RYQq74RHcp2rwrO3W+9leml+Guil+Ebkh9yaAFaC3FMuaZyi+led3fh
	TietmhFKWk+JPZ+YsEUNQKOFhkXlGosoLU7W1kKOvL/MpqIvEiLv/FrRko0hHsuIywlZe3BqwAL
	4uA93m8TVnU+Z5JCY2xBBy35ekYdwx0Guwy7ltnO4eLgHOs663vCnQoeJDztnlv6GF4PmTYZSKo
	UQNvbq00y/tpaROsE3kHJTGrLpVgzdFdEGQRTAsZY2eKkEP6vdKjRjbKnXVyLrX1LF7E7Vb31C9
	OhHW6VL29vxhnTGn+8KCH1X+moMEUIZFgoYRQV5Z2hXLa4pimCq8HvfbgL1VzEIeb3xseM4Rgb3
	Yx4IeEkh+eBpgyrKM6v9WkbLZuoKqPPd/Zi25qTxSaWDGUY/JXaYbgbfsr9B2gXaedFyPPPFYVE
	svZ39O/avpH8Z/ac9FFUMZAmYXmtlw92HMK6yUezlsJQthtBbWGbg5VcgupFmr+l4GeUZRlWI2e
	+391Qbet0fVHReVFxhEv3R8WYNxL11CVyZy9rfkyF3y4S/FQXmoHfybFFIieHBrV++ZggTWuIdv
	rk26Tpmns+f4Et9vGwlSCHOVzv0BlEQkJTXvji5WrAGtIg7vqWbW5Zp/1BNRjiz7o0SUVIZVsdk
	rFc/RIn3X/iTYg1tdZcpbURFZvC4=
X-Received: by 2002:a05:622a:313:b0:560:3e17:2d50 with SMTP id d75a77b69052e-560508e93edmr13182151cf.2.1797496221608;
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm38513086d6.38.2026.12.17.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios
 overlap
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
In-Reply-To: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:30:20 -0500
Message-Id: <179749622008.2329398.9076644073235406422.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: n3fskrppax3rmeh595pobdjqm1emzwpc
X-Rspam-User:
X-Rspamd-Queue-Id: 9E366180006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797496222-98660
X-HE-Meta: U2FsdGVkX1+conepr5mT8sDnALbswr/UXPao+n5HTeta+Z3Q8OxtfK9hx1RXIrtmzmloDy6vWOJq0b+Ib/VS5UE8ngEWzo/4Kjt2o/0KVoeSVqL8T7BC5qwP6fD0WhTblVgZxJayAVMlPaBzth1skMrsVPo5+8e4Bb4RuEadHPfheTIqnkoRVCwZ6O9ZTl09uDUpYyZZ6GWA9ZjgUDl5HanlPBv79/VPWO4ABfwZAZNGe+OcwADj4/rec+G8FKEa28bS9t5MPq69emkzFtZEoNZ/4T6oz9hlfQAibG9P0iKmDyReEdW4zNm3GG6/veSSJPMrZPxumVoXfON8L7q8eY6hh3MCleIpJhN1d08rNzQgo/w/JVM6u2Rr54GO0ZxCnqV1RxYNOXngjvz+W/D5MAGc7zPoICYpaqA3Y3IuWACpddqhr+V27+nXPn1d4hSLoVm90O2giFPLzDdQbpVmqoucNzyTlM4RMSbW9T8fU8f6HTeN1G4g82SYOv9BNvmiX2XUN/9vjxU2JQaJyn89fTyXqPQgfSGdD1ZDjSwcQQGNAff8ogvCOHm1HufArw0s9ge5QSlUjwKlD86Uv7+dlmp6nqffUIspmYdSRNJ6EoCnY97FXOQX8K6zAgephq9Irqq5bVMQGU818d6F1Rsoz+YI0uP8ztV2WoSu94M9dYYo5N5ZrnvdQxRsdrWi1gxDSJzQRUadG3RZjO4rk8QSDLjK/0wiEeB5CL8+9eZ3UIRWdfGHMaFatmiR2elOdQayMoxdY6DR35sd6xb856WD/qJVbeOdhrjz0GGs+U17v3dckJgjwR2BBL5FxIDdxN71SJQ4vgvnT1+wrTo3zoQNxewVy9ICOtnQCmzE2J6WLTBT4DYAe8jyinjFhLJyhdngeURyLspZ79w5HH5I6maHzE4TfJ6eKaCXvd6baACgGAZBq+QRbq0tMDWlsfsCeCy84vEiBGuzscIyqC4SfEZ
 mrdZh7BM
 Scu0LF7Ap3a5rrqx+B7lTsy4+9ayEY/qZ+0kYZkYNoesx30RGmmRR4C3Y67B0sLVsFtXg9pxAKV3edofFwtuebQt3pbVWjkKnJjGpUrG4+TU5SrvybEaUxeMNKXcquhZdIjPMBvE5vunioTW0DLc05Or6pJjlsgYvoFFOaYGemBcKuM1ciI76m2VgeVJucmObgRAW5b684RUBROvYXeRQyd3Ic+7nFBqHL2ruvFiHX0/OJ4jopkrX5do4xYu9x3gRUQXuAoYtkl86Pd2bhLQHiGMFUd4kXPuSP+6Jrs9x//792LsGTINfxKfpxqkA/MNfkBwiARWYShPXS93RGlyqMBeMEGHZITfKGL3KJnGkMSxtl6wvTmEMzUncSHO59UnsG+HeTeVBdLvsG77lLrKNgGgHYBkGvQrcgbzlX3JmqTYsjvQ0GtvsJsU+0/iNMrZiT6bjg5wzw1pW8Ckazfh2HuhGZ/ihtFGuE5j9G2NOIy8/RT2b/pZTuve+ifjYr9yRj2oyV5wSE0tSO4WM3IyM6dVg4gt7XUKfd9ms0VsE4gR1L5bxvq0HgMWZIuflOS2SUypFsri+7n4gf7zufDj/MmdkgYOlbJ/zvMRwsL5gtl0YWqbeNuINlK211jMHpziCr9QHw8qRTN4UrA0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() returns contiguous folios: each folio starts where
> the previous one ended. Existing callers (udmabuf and iommufd) require
> that we neither return holes nor overlaps.
> 
> However, a racing truncation (e.g., hole punching) can remove folios we
> already pinned from the page cache, and a large folio can fill these
> holes. If we then also pin that large folio, we return overlapping
> folios.
> 

this hurt to read

> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Otherwise, i was able to reproduce this with some targeted kprobe
nonsense that shows it's possible - though not easy.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

