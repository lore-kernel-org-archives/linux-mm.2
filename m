Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27AD9606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DuPPCHwl
Received: by kanga.kvack.org (Postfix)
	id 41C116B05C5; Tue,  1 Dec 2026 10:24:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F32B6B05C7; Tue,  1 Dec 2026 10:24:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E38F6B05CC; Tue,  1 Dec 2026 10:24:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1225D6B05C5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:24:15 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B4D4AA8EBB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:24:14 +0000 (UTC)
X-FDA: 85495785228.11.3635688
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	by imf18.hostedemail.com (Postfix) with ESMTP id D5BAE1C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:24:11 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=DuPPCHwl;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796138652;
	b=XJTWtR4Um+U/yN/5nSxCvNOpPV/zEp8Xg1wXUWZPqMt5n74DBKBvMOFa2YiIYLrwvKg532
	SuuY9ykDhZgYu7pCuQEttPrTii/L9dlqiooc7LWRBkHFUbqs/mc10RxOdMemSYMPgNZeEJ
	/fSLfTgNBjKTn1m8HfTUYKg9zX//keU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796138652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S7d9F/CHkA6XLHnhFdntzZGglsV0DXXeatXmbRXaIEI=;
	b=Ngnn3/tmKMH/uyC4IRk/tne3xma0zIvhr+exIq4XNX9xayj6xBFo2BDtTBUjektd9Xk8Vn
	M27ZNb6VaaKNLsf6wCJi//FbTyUXfGagCrt1hOUNU5JjKXoyg7XQgc4eUFnXaTd3AWwPC9
	2I32N41vg6UaIsC4CN4nY9/mnz67GO0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=DuPPCHwl;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf18.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.21 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796138652; x=1827674652;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=S7d9F/CHkA6XLHnhFdntzZGglsV0DXXeatXmbRXaIEI=;
  b=DuPPCHwlq8KCu/4A69q+jlL/lCmAYMh4lafLDAFcB0Ekb//82pEAICk0
   5vMfg+9vT5QVUTa4JCwH0OEBbDZFg4fY6zQF++Gv0npgqwbWSE/lNssSp
   YP9X462NGem4yidBEcbXqAZX7Uipv6DEps+Vxy3v1z/6WS1nsGBElSElD
   DJH8JIYbD3k4Y7dWWkwy0p8Dwdv3NpCwiejVrE+HL9gTx7oMbYvt5VIGV
   3rPtSo7oPDxCSKGznd7BGAjW6QwTCvf2Ra/z0gNrgknXZdRwSRzH8SACX
   /KDKmuj3zzJa+TgMVuSYsEi8a3W2NxaEASGtkM3kd/MxzDmmIfYp6Gthv
   Q==;
X-CSE-ConnectionGUID: 50lXLwUsQSyvW01WCP0Lig==
X-CSE-MsgGUID: 7pw/EQ6xR0aKhQbXFiD5+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5120469"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5120469"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:24:11 -0800
X-CSE-ConnectionGUID: iwlz6WUYQDGN7dXU12J3ag==
X-CSE-MsgGUID: z3bffw5sQdGj7IKYEkxbAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13560817"
Received: from jjgreens-desk24.amr.corp.intel.com (HELO [10.125.111.28]) ([10.125.111.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:24:07 -0800
Message-ID: <886b3ef3-d5ec-4b09-9a98-c1522728add7@intel.com>
Date: Tue, 1 Dec 2026 07:24:06 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/10] mm/migrate: dcbm for Intel DSA, on top of the
 batch copy offload RFC v6
To: Daniel Byrne <daniel1.byrne@intel.com>, Shivank Garg <shivankg@amd.com>,
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Karim Manaouil <kmanaouil.dev@gmail.com>,
 Frank van der Linden <fvdl@google.com>, Teja Vojjala
 <tejavojjala@google.com>, Pravin Tamkhane <pravintamkhane@google.com>,
 Kinsey Ho <kinseyho@google.com>, Wei Xu <weixugc@google.com>,
 Matthew Wilcox <willy@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Vinod Koul <vkoul@kernel.org>, Bharata B Rao <bharata@amd.com>,
 SeongJae Park <sj@kernel.org>, David Rientjes <rientjes@google.com>,
 Xuezheng Chu <xuezhengchu@huawei.com>,
 Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
 Johannes Weiner <hannes@cmpxchg.org>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Rik van Riel <riel@surriel.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>,
 Fan Ni <nifan.cxl@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Nathan Lynch <nathan.lynch@amd.com>, Frank Li <Frank.li@nxp.com>,
 Dan Williams <djbw@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Mike Day <michael.day@amd.com>,
 dmaengine@vger.kernel.org, Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Dave Jiang <dave.jiang@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261201141259.2124188-1-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 37yzjhww1rg5psbji8t9y3znbwd3kkee
X-Rspamd-Queue-Id: D5BAE1C0015
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796138651-967526
X-HE-Meta: U2FsdGVkX1/h78AjDHoz6zNwGKYiO0WbpEBg5YpTo/PMSGEYXH0RZTyRnN0rL4gAnw6fezj3qoqH7NyoAHs8XzbSkNP7ivSHxBjSO8NJLNNIUD6tq8X+XKwhgOp0LUWbL5Pu6NAZWk5RTbBUjV1K3+y69joYv2ATe3H/Lfbk/JXern23XVC0042NqsVBWVW2Y2wbq24ZXhbDtgj6MP5TjesgUsP591s38BX+X3lOJVr1++OuoVo5Fz9lfK1p0jDpoT5Lq+twRXzJESZLE2WP7o/1FuW7ak7oUBod4+6SwCrChRt3d7kV9ODmpHSUcYZfhqCKe2cHWcl0m/tq54C+HVUBBo1TU358zZsO9kt0Y9X1dfdKUMVtSDtrYIjsf75mCAC2fjUfu3UpRQLU5v3ODnbqNaacR7Z5EEdKXxAXlsIN3jffNYguMDq3qTlQLgeCxLhARB5az4Ss9nOb3KG/bHvpJateGTR9UQGTU39HtAimPeLtZ92ecYKSCi9OODE6TcDwvLY8uQGbDlumjeQ76qF5pAINVhEc/29LgU+oJQCrl7Me2r7YSjudSoxteEq3i0iVAIGRb0TtLTfJCknupAqiIG0UUZEuO2AJ85/1j8e9HAmB25jhcxlFZAsKE5p21mcvEWB9Q+U8oumSAyPOORijiJvv2zNZulmHethWJkKU0tqBVCNo2hwTGVXZy6iiSzxpmxeSVnhLLz4lVLF3t4kG6rMA5UfGVr8sRLZIes4VPDNLikmLBlsvd8fToRvRINdwK5jTN9zUl6cqiCxEAoxwFPU8I4KPOxZszETR+W1DY2QHJS3XLqV7GWy+12TGwD5Bg4NTV8cPoQVlgDFthNT7FByZkj40gnk6zApYsnvdj4fETKFmO4yqbqquIx1VbqXzcPOy2ZIFCEdPeNcEV09J2sq5JJneRXPM6LdcYpiYAsLbUtddxavwMF9FXrn7OjRgNnSMZAcuMH/Cagg
 oCuvplxI
 OIk4FWIqDazm0fWM5tYhiKTbvv1NyQMtaQVtCF0A8OIWqrXo9SK0BA0VPbvaLgCBUVENH+crv+Lmhw+MZXRyloETepwTu92suG/kUPgAmNOZpQ0b6GZijgrIbCajii3sjtMW0gxQ2Me8dC/degR6yWM7p37X7Md0+WmWxdWo0aKbO3sIKTMIIDXpstVX3Fr7xZwVx/6ItJYSqWNRcHB1YxDtTrJcY3Qq45wHifQ1JfqPuqi1NISLn/VNnv/xZ8f/cLcfL1p+sW4yeHpLuRA+uBGo/h5zZ3XhvqtQBzGgUR0KxLVWkO+VVHMferyOpmthM5QqxmTXlLkNmZKU4Q8X1YAUfK+3WPH3IPHuYR2gO+Z16nQ09xJK/zbKcVjSBHhcJMDyItCe/vAE1N/r6IGkNIrcV6LH4l7jqOzhE9OYvDY09f2yW0xHwnxWHyXJcUHpImP2/Q3OWooe46ot0Yt+3uEyBb3WWV7BfE3MH7xd5j1spwT8VYJaPMd8s2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 06:12, Daniel Byrne wrote:
> This is my implementation of dcbm for Intel DSA

First of all, what's a dcbm? ;)

Looking at this, I'm having a hard time understanding what the goal of
this posting is. What should those of us on the large cc do with it?

