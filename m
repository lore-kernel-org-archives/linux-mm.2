Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E2CF606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoxvuyiV
Received: by kanga.kvack.org (Postfix)
	id C1FF66B05B1; Mon, 30 Nov 2026 07:38:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA8BC6B05B2; Mon, 30 Nov 2026 07:38:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A986B6B05B3; Mon, 30 Nov 2026 07:38:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 46E876B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:38:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9DCF8809B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:38:53 +0000 (UTC)
X-FDA: 85491739746.04.944BF2B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id C114580010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:38:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NoxvuyiV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796042331;
	b=Kfz01yF1fJKcl3I91Gy9/qzIhvyf6DmDxWzhqIAEGsGqcWL1BEEiCdgOisTz9kpweJFKIR
	qZNmdAVETI5hYZmF0btCakVFJAA0qEBAWK2fOrl5yf6VJeGSKVUd/2eWsxu6WCuJxdHK1A
	RtALINQhL1iPuZPGSYLf+MWwQYSOpiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796042331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=elqcva8S/j2LFhQE4SsTBDXDcIO4fFBKcdxDZC+Igx4=;
	b=BSyZkfaik9x24OtnJnZthvd7/lxjFXLIDLKPgTwbAZdWV2P1vxlSfkIf1JJI+ZYcLNFF9+
	ZG83FdxaxM3efWS/cyaEuEep3SI3AUuyYShzNZrwNVCBWc8Eok1f/m7DiP/cyDCZTwived
	IEsCJBfygM1fNUGxoJe3GZaOt3qjC7w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NoxvuyiV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0060D400CB;
	Mon, 30 Nov 2026 12:38:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79AFE1F000C1;
	Mon, 30 Nov 2026 12:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042330;
	bh=elqcva8S/j2LFhQE4SsTBDXDcIO4fFBKcdxDZC+Igx4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NoxvuyiVyjmdua6xk3GN0O7bSlvagPekawy1G2P+WsEpE6lg3fDeg2xvBpzNjaQKN
	 fNjt3nlfVCIr2NAGtDsgWYKb2dLX0NZZSYqgPOQiz+pBvxBDii2DRuJ+heVotcJqaV
	 T3vKcDhMvHHRGCJKE18u74FqhAfVdGYZjrwLVscY++N3jfVhypXWPFWwObeuhb6Asb
	 yvPYrek5DtXDugPuUntCS7N1WtfK2Xx/3e7lyz24Og+aqBMRfpLpZP3qIAy8ev4ZhG
	 8k37NKg0lkU+BRGz91j6DjtSnpH51MlMGSvrzC9PvRoViJEayjAcs56F25Db1QvLQ+
	 IwebWITFuGy5w==
Message-ID: <13a44eb3-66fc-4582-be57-a424da1d8d32@kernel.org>
Date: Mon, 30 Nov 2026 13:38:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: fault in ranges that start at address 0
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baoquan He <baoquan.he@linux.dev>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261125173202.3636133-1-hengyul@cs.unc.edu>
 <f5ff8f43-c75c-4b19-b683-fdff0c6dd7ae@kernel.org>
 <20261127100457.1388226-1-hengyul@cs.unc.edu>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127100457.1388226-1-hengyul@cs.unc.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5g7jziqg7y8goxhx6i39mexk1sa68uax
X-Rspamd-Queue-Id: C114580010
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796042331-893259
X-HE-Meta: U2FsdGVkX1/81fO03Sr1ZzHTMbxzUIt205K5+pxalzjSiHvCvQ8niyA3uj/Uai4Ei5QwF236uQVGCFFAt3idTf/Vjr1lnmNTUItVF4zi7EuKd/nXMYZuuT8Y1KhIOAxzBHpqs3ZPwLYGonszN/tmT0O6YjHCMAcMgVha9cBwMAmqjCeb+4ckRTEMxA1wtP4nz4ZpTkNcPY9ilBBvn2vwkU7IDccF+9uxcWDXNfDQBt+rN974AD8b2wC+8vVDK8uBO9rimXV4P6YQLDOf2xJ7ktoU5aX0VKqw8pMZ7ShmQNcX+yS31UOuQ+7kB0e6V/J07Pjx2dx/bIaYLfuhrelvwihNHDJVbsEteRMEfbP2K9DDUwyw4e1vLiWxib586HUQRhD8MbDyJYu5ZlZHdPI8EgzpZuICAvMwZ95CuJ1agBsRJ/ofiVXy8akeLVPhHSw2+uFRoScSN0UFmeMijGm7/HBjhFXSfRLOMLV39o/LnA10qBBOhUpAfhjyRDSbYBEvCN0L88u52wMjrR4ttLXVqVM1Qmc1y6Hb3CaByTtkXlm6NovcH1pdu2QV0hBdXv+yH0Ln2Mxzaq7ZrR9ps/tYYJYh/gRGJYlyE1KF3rDBodPvKyHgnNyHw22HfoHOkzw0Qj7n69GtyX0W1GyNRsQQ0icI85mFtK+kiM5Pu95wZKVk95imj9ThyJC2VWCAml21Kl/uWl2/bvuYp6Wq+56xIO6Npm+Winz1OGOoHqUWjmhdBmsVnzYXt6GFrgufy7GJbIRXFqvOk457b7pNTiMqPML1q6plxvKLmLeAWHuomy02tD/MsMctQnIaxjZ/IvtxyXxMtBzeBmMGGverGZxVl041GgI4D6mSuLkFBhoTdGQx1f84BGryyM4RbRBPHIbfIlBGr4PgwX1t9pCygngptZqVyy1F2EXeZHvzspS63X4xwNtTHe0Yo4vcCV7Q1t+nT/GyllOBU5+O57lyxMj
 U4H8i5kC
 EPVxxLKDPlLWM2YsVNclrShCGUPDHzgVfWqS0Zp2wLokU+VOfiWgTqb772Oo8iGdgeCOC1AtQxqMwKRFbgKc2e6auwiisk+dMyVidtijOVIkM5MIXY/jvlB6XuncM22TNieQvwJj/m5xYyT4gxpZgBu7DPTCY5YlNsU6UUt3rvR2kcZVHQNXaakI3bz78ld9UuY95fguIHCGSoW79zVsAsb16conGtVs3qpraa3pCxgBehbm5XFz9uePYfTJr1geqMNtcf3i5xzMUyr9nPokcHGeER4OLjx0Cci8sPabpU66bnH3/94S1gag6zHRKyPiLFZkH4F3z2bsTR06WQsPOIHIaQ6yyM1Yk9K6pAv43u4GJ8V3NdhDm1/xpcVGLYAkXkKF2mqpVImkojw4yDA9Q/w2vPdz7an91BpaCmFql2ndQS90TjUfdEDNdOlNrQnXSlwFx0MosBuC+wiUPvtFfC/0/3LDYeLanF+s8wG64yGlSznxXqaO4TXMdaKIreITk6NCo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 11:04, Hengyu Liang wrote:
> Hi David,
> 
> On Wed, 25 Nov 2026 at 23:51, David Hildenbrand (Arm) <david@kernel.org> wrote:
>> Okay, but you did not actually run into this yourself, right?
> 
> No. I found it while comparing the behavior of different kernel
> versions, and I don't know of an application that hits it.
> 
>> Likely this is "nobody cares" and we don't need CC stable.
> 
> Agreed, I will drop the stable Cc.
> 
>>  	/* Stop once we overflow to 0. */
>> These comments are not really correct anymore. We don't stop once we overflow to
>> 0 anymore.
>>
>> Likely we want to be more careful when calcualting+handling end instead.
> 
> Something like this, in all three functions?
> 
> 	unsigned long end, cur;
> 	...
> 	/* Page-aligned end of the range, 0 if it reaches the top. */
> 	if (check_add_overflow(start, size, &end))
> 		end = 0;
> 	else
> 		end = PAGE_ALIGN(end);
> 
> 	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
> 		...
> 
> A range at address 0 is then handled like any other, and the loop
> still stops at the top of the address space. This is close to what
> the code did before a7797e74bd39.
> 
> If that is what you had in mind, I will send a v2 like this.

Yes, looks good. Can you send a v2 and clarify in the description that using
NULL is uncommon today, and usually only root can do it etc?

-- 
Cheers,

David

