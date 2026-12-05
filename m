Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64506606A681
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 20:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wKNfUE10
Received: by kanga.kvack.org (Postfix)
	id D831A6B00EF; Sat,  5 Dec 2026 15:17:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D34706B05B1; Sat,  5 Dec 2026 15:17:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C49DE6B05B2; Sat,  5 Dec 2026 15:17:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9EC996B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:17:11 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1D76FC06FF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:17:11 +0000 (UTC)
X-FDA: 85511038662.07.D2010A2
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	by imf11.hostedemail.com (Postfix) with ESMTP id E55EF4000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:17:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wKNfUE10;
	spf=pass (imf11.hostedemail.com: domain of nico.pache@linux.dev designates 95.215.58.242 as permitted sender) smtp.mailfrom=nico.pache@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796501829;
	b=of7z+xgXJxpSTDEt0u85fIob0ZAxqTWMSSfYqX3TSa67m2J3BQWRWZC3Q47n/Vl6GNvmY2
	30q+dDxrAEd3hzjkNCtSsOTX2uiJX7FpzyFirY/jIzoS+u1QEESR1CXouypZBYkoWbm3/7
	OyWJKHvRYAFRINBAbmpA7KWm06C0Bwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796501829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9EbEaa22Hf22T0nYPV1DqmZw6uOO22HEUKVUdw4u4vk=;
	b=JC7dqbIwgjo5nSYXMdujThJcpWXADHIWmOjvwPyHZISbkuKfJFVNYLvqghsomibeZlqDN+
	XKGUx99dg6Gp8qVKwt84od8chfHKQwo7oc3NT8QyASVIHAkpRLb8XePz613ycSZBNRooML
	5vgHOu5Zz8ZbjVtm157SvH/4VJVKW18=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wKNfUE10;
	spf=pass (imf11.hostedemail.com: domain of nico.pache@linux.dev designates 95.215.58.242 as permitted sender) smtp.mailfrom=nico.pache@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0VHFw4P4/I215YnPDNpzYyH3St0qiKy2ky3dTSucb9U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796501826; v=1; x=1797106626;
 b=wKNfUE10dy1doMj8/YSBcH6eypDaGKuhVD99MGc19H31WnOZTL68ILRSVEsEj4CUpy1JBUnZ
 OFfnfUAik6MWHU2Q1bxytspK8DaUmjxzXCKX6BaOFqAEZy7hFoY6qmeJ31AEx5+kSDw1h+MAZNn
 Au+WPvprk5dIUxODPQpp5FDw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 04b2bcd3ff91396c;
	Sat, 05 Dec 2026 20:17:06 +0000
X-Mizu-Trace-ID: 04b2bcd3ff91396c
X-Migadu-Flow: FLOW_OUT
Message-ID: <02b38719-02fb-4783-949b-2de8427f551c@linux.dev>
Date: Sat, 5 Dec 2026 13:17:01 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
To: "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Usama Arif <usamaarif642@gmail.com>, aarcange@redhat.com
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
 <d5e378be-f8b2-4b0a-91a9-23e1ab78b8f7@kernel.org>
Content-Language: en-US
From: Nico Pache <nico.pache@linux.dev>
In-Reply-To: <d5e378be-f8b2-4b0a-91a9-23e1ab78b8f7@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E55EF4000D
X-Rspam-User:
X-Stat-Signature: 7cxmh6o66tpz88kfgmmd47nfs3ur31jn
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796501828-695788
X-HE-Meta: U2FsdGVkX19uUSeNkJD488BIEbMYmEtJZ/KcPrb3JGSjjyW0PLjYHYQEhQVOFyJQZr7oUwaNTGLvoA7Bp9Y96B0ZUjKo3sPrijWRowPiFTMazL6VxlmwV45egErUlRMWe6hWT3A7446EU3LmApUWqdZqYWCN4CFbiBjGvRceUQeXPgeWEseGQq3XuU5Y2wbWN+wUeqC1MhW7xiiQhR/gwjf47m6SNH/6ltLHVNb4CrDAM8G2H7cd+M36Hvm45TLgj+keh4su3g2sbWsyMb9zPcBDXHV6aC0FT8fEVEm5VxFyEoU8Q6gjFi47pg1XIrty9Z9AJXMP7UjPoDx+HLpnPJoJbmapVMJQacl0vvsvtdthZ9LC8zCAZSADMxTy3jUDz+BOrpfTIO9VfeK/+Zdwg8Ld63xfDIUE0jZ+T2vFTw001ZnUsaJKiwkyFvP5Wk/6WleEnqKh4fhz4U2h+JdhNP1QYn96UG4MbrOxEdw3DVKtmk13sgt2/TOL9QjcLrUaJqMuQIRgAeAu4jGzpfSlzD4Z77FWHZxYGiDfdRebSBjj6WOG+C6hFgw8mEkCKZricZVM3G5VxejZxz2i2VClM+ZKDtp5rk8a92v/hYq3/7R6Lyax499Va71kTi1con7Y1sCNlasDecang5AAD78+SD3KpWq0tOXSc66Zet3oZUybn5BWl+d75GU1tXk/WplE8yiVqaOKT04N6k+dKBJkVGqvapQVprQmXvuAZFvKx8I7KUK/B2ElfcrXv8Es18JKXqbsFI7in5MZTZJGWfIiT1GBGbGu1I7oU1sdwL2YSx4FPczm4XyipAAgXktl5+lTO+/fPPo+soj0MXrIisJg64/SF1K1hWWf+5E9x3X56XW9IJxsYmHYuq0DLP+axnmiUtWDyUyFKzqxK8RJRYPR2YK82WlEZnj65+Bvr/GNTxmm4QtzuIZuCl8UIV1hiFSwnbC5RuNS8f94zkKFVXx
 26n+YNm5
 cGL7TFpKJrPGJ0pA4KOvJITpyPM4dNXVSjTHEbxN0Ia+LUgEOmEysNpmSKiLlneGKE3WWEYgi10nUK15Z64+KZaztii8Gt9gDWXizU+tgaj8C9uIxJDYvNYywr5hnk2TSiaGoZriL7qc2ZS+R/kWIQTp4N6uUc30/2WQbHnYq4RWN/1XQ62zhfKIcbKYjN6IjbQ+yIk4/KkaxUqNcAQUfT28CkcsBOwkqusjDCtqaVnuXj4qhlbLB6CKKvBYwxYMDZmG9MeAaDJrgj/xZiULSyqcC6+8AkmCLUSs7FLrREXyhz6trUbQV/1TXNrINWDa9ynbjng5J24MyoFXnFhPSzg0UiLU4Zejz85HwmRhJ8VZdh8/WdjqKtf7rNug2XfpoRrIwXw4geKV1jLQSOixvnrC/yXvCjXQZPcyjJxbhnsFqlbfJRHz3naQzhuu9zwPh5vKggJooD/8LDSZDi2/GAkhrTYaUzg7lb/Il62Uoab4fBbZbVqVgij41bRbZ2gf3ORTV1LrQiC4OULdU4XJ9Kk2KpMNLa71WlzJmADy9uOYR1fBVG/XcPLpuRrR32I4HtPf+4NCFXEH26V7D8/DP6W2zfmPtPmrMIXwGBYqy5r6TcGY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 10:46 AM, David Hildenbrand (Arm) wrote:
> 
> I think I'll reverse both checks when applying.

Oh yeah sorry you did state that in the V3. I also forgot to pick up Xu 
Xin's Ack.

> 
> I don't think we want to CC stable, right?

We could, but i wouldnt say its a urgent issue given all the other 
stable work that is being done.

> 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


Thank you :)

> 
> 


