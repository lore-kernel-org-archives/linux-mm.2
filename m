Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09EFC606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ALbR/fjN
Received: by kanga.kvack.org (Postfix)
	id 2065E6B05B2; Tue, 15 Dec 2026 02:54:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DD656B05B3; Tue, 15 Dec 2026 02:54:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CBB66B05B4; Tue, 15 Dec 2026 02:54:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFEA86B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:54:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 58821160E44
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:54:47 +0000 (UTC)
X-FDA: 85545455814.15.FFC5125
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id 657FE20005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:54:45 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="ALbR/fjN";
	spf=pass (imf03.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797321285;
	b=2zvkxTJAO1aoi1VwSRqxjkwOtnGxXeiPebywEy7q0b/FXwi9PaAH/mplSGrhd/E4w27cHW
	GW/nHHHJ3B6vNY3vRaOC0Dwu4utsFx0cIw60zRKUZpsHfbrQXZ0BvnpJ/QDyGdGnw44muf
	d4En8+olCRci6u7gUAgsluoX6pOgQPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797321285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=stlWU/p4LFuUOvj/aj5zfLfRaCYM84yGxYntHbGZapM=;
	b=378V8q6wZAGykpCVIfLGHfUZbOvm0/MaPyhfpnKpH6mtPQ/CUfbcvUyh7dEMybQKpsZQW1
	kTgm+99foJTaBjeFiLZQ46SKY5MP6d63gFyP9ZxVIHa3IdobPvP7v7d+DWjjqsJQ7OdyIP
	mMMQS/lZoV1oWgLNL+J1CPStSrDFO64=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="ALbR/fjN";
	spf=pass (imf03.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7B9D51477;
	Mon, 14 Dec 2026 23:54:41 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DF1953F632;
	Mon, 14 Dec 2026 23:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797321284; bh=isWsuEZddxtpTF+fiz9l61E8nwSfzg6Mn27PeJ5X36Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ALbR/fjNkO/b1Ohbf04R6nXD24tdBLo2qkEonNONzv66xBQtftvNmGoDEnSO4jBbg
	 Va+niSNB57JPuwhXvCup5f2UckhS6MxvGeIfw1A/swXCpkBIw9qSUU5esjFDNoKb99
	 cPpQRXWw07CqZ8FuroVad/8EKgCh7p3b+ciPDp0M=
Message-ID: <57ee90dd-dab6-438f-bd88-f77643e5954d@arm.com>
Date: Tue, 15 Dec 2026 07:54:30 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 657FE20005
X-Rspam-User:
X-Stat-Signature: kwrz9dposgzz71wtfw6qn3s56cqu7kso
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797321285-479109
X-HE-Meta: U2FsdGVkX18Rxs9XWYJMdnnKuRHzp2vHDvuEoza+EjltEOmXGbgmtwLvwyof9C0JOXYGQ6hb7+SMIK+gHzw05vHWczAoJc73wCase1uQPDgcLl/GkB0J/MVYv05Rz+9a9wXWsoz+60ynYU58V6GjfjH9uMLFQqEQloaxJ50+Wdo1sceHsrqkqYd/2NTptYvzLGJ5EAqMJBAHtgkw8KfkiIOsaDyQRZqCra7I0cFt2tX5rQbOrl7ks9TEegBdUhnVxj7KyVumOQ/Oy8oMjhuP94/LJH4al/nxENK4zsxJW1w5CQcYJ7s42DyD5k6EkCnfgxz9GInQpeLtloXHknirWmdQLy4VCmz6RcU6PnWmak/rsw7+0rxNExAr3QIItU/0KLTFP2g5u3sZFSzJqTGVP+cYnITMT4Xviq+ITTig/oviEyS+XoYSOxMt2K1e5B9y8XuDhDql6w1CrIHpf2U4bdkDE3/2rqPAG8JEjow/KqvgW8ZBktAeFsIkDesu1L+u/mu8AbzNZxVr7ggschs4MXUS4wUM3ZApzVxWecVf0hYQy4ryYJPVWWsnc+2vYABmGLhQiKrxFKs5194Q0IGaM8zZ4h9X94ZaAdY4H4ybxwmffWkg87WH1RIfokgPw+1BM1IPLv4bHGw07esTIPIZZB1rPnVhth5k+eUyza6x2XhWQhqDKnkCJAUT261SzAokzhVc+/l/UrpfRPalvbVS3L3bkIcNtUbxF7bIK6l/PfiYIrShfgy5PHS0dktmiovyt7NxcGZ6LZGDvAqhkEx4Mps5Kwz9u7IfQ9FpylL5NTxGWs/zxl1Wzndv2k5AEKAyVdmP6wQ41utNQwbqf/Wv/4YbS1ro3jCC3cmMfBWNn6Fp0DMlyeMK56RTB0n+N3B1+OEg5qxZABNbziGNowasFe0Og/g8LNG8hVubhJALRJWXXb4/wOkzf+B6ri5xlk1zquMyCSKzDUGiY/8Y+jd
 MBAb7eGa
 h+Dc7dqApfmfkl+r+g/k/99yA44UL475zG++nxist/JZcfpqcR7phsiDM1gP+ElIRWVAFmHRrSFsM5KeiOG/sNgse3BN0Rjr1r72UmzvLtM5NaZUpP6falv5fWNRHHnTdo4ca+bp3i3LJACqKv0FhPGYCLw+K8PUEABNJHwDMr9WNLam+2vus3kHzemJH8ymVXhWF/GIQyGmMRE6p1R/F/yWWjS31SrRzYhquNsQAW89sqwHAGqt9pALYmKPlQcUvUiLwfSQfopoDIcX1KxRoy8UsQiTYN0h9iMQkbVDgfcrJKJJX6eVkun9v/AW4fR6L9csJHJF7Uf4KYWuGAr8wS/iWFKbTDd/DxHif4LFYwv6XgEP24lS6QUsamvVOPF5rBskeD2Z666calcwK22l6V3JudpQhod/CcfdNLcs489wFKzCfngsOHmc4JP5xJaIWdCJlJ/lXtSgidQdyWd585sMN2z942SfF+pqU/R6+qF71hsImBnWpr3Zv375oS1K6Tpp3ji5XmpmQEF7dR96mvzVJAF3kcf/bEcKDg05GKEoijrCLMCjyIgt1DnUpN62LWibT6UMRaV8K5jnRtSj2+1++a1z76uVhAqXDZrEPudOQgSVpPIx1kSqOM6ZSIYRQJhFdW+n0anwI0VsDBAsx5rWtWwwCx5eBJHNmxtkwh0QHbQoQOf2D4SkKU2eeo8v2e9ugoIBQy0bYD7K6rI45CSrvxXmSbuCyzY8Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 10:13, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 624 series touched the THP entry, drawing 3,696
> replies.
> 
> Ryan Roberts - 7 replies.

I guess the stats don't lie... Right now I don't have much capacity for review -
I hope that changes in the future. For my entry:

Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>



> Liam R. Howlett - 10 replies.
> 
> Remove both as reviewers.
> 
> Acked-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2a4c25b31a9c..9a0fedd51f5f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17894,9 +17894,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
>  M:	David Hildenbrand <david@kernel.org>
>  M:	Zi Yan <ziy@nvidia.com>
>  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
> -R:	Liam R. Howlett <liam@infradead.org>
>  R:	Nico Pache <nico.pache@linux.dev>
> -R:	Ryan Roberts <ryan.roberts@arm.com>
>  R:	Dev Jain <dev.jain@arm.com>
>  R:	Barry Song <baohua@kernel.org>
>  R:	Lance Yang <lance.yang@linux.dev>
> 


