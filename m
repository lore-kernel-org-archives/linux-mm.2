Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCAD0606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm1HBpzR
Received: by kanga.kvack.org (Postfix)
	id EEAE76B05B6; Tue, 15 Dec 2026 05:45:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9CAD6B05B7; Tue, 15 Dec 2026 05:45:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6B026B05B8; Tue, 15 Dec 2026 05:45:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA0E06B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:45:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 39574A8F00
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:45:24 +0000 (UTC)
X-FDA: 85545885768.21.276D076
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 79D4D140005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:45:22 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nm1HBpzR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331522;
	b=LOZH3sJQL745gyQH1xIr48vrBCwhprZXCuRBQBWo4/pFbBAV5lpjcJ/d2exmdzC815dCbq
	Y+R3+U6ampEkrrsYfX2kquCh6R0RBxL810Oflb0jtjYCd6xFX82pdhb7Ai97vs7k1sMRM5
	eLfrSth43tTRgg8qHCIMstJqqTWCrqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cSFpIyE+q5oj60KVoXGG38B1eqTCBLbe18fYxs7Ko4U=;
	b=Ch0qM6tXzIjR0ChR0mQgQajeybwC0RHxTHEmY0H2OjIXpx75LUroqcYj3o3cXMosRX3Uhv
	c5mWpPKrUad2afbiUwf2KVqJ5AoHQ63AEDCuLxbCsHuZ40uXrDDqPGEt2NoeHmy7KEPKAe
	IgD45mqQyguJTGOMHlHg1Js8CZiYrLQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nm1HBpzR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20F5362348;
	Tue, 15 Dec 2026 10:45:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973541F00936;
	Tue, 15 Dec 2026 10:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331521;
	bh=cSFpIyE+q5oj60KVoXGG38B1eqTCBLbe18fYxs7Ko4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Nm1HBpzRB5ITBnJbBN8nMVAFsBofK4GG5Kgh9ZFcXO8zQGDySDa8F4GVr99hjwEJJ
	 JBdgDFvlfVlwPHueo7AjWaIccFD6fNS7EaG7WjA2sbMI2ODgrc5PM/dOcJUipooQRJ
	 6yCZKLS8njjK3GAqVzKdIJUZWneTXJ4Y7Rc+5ktEi2VNzD4zEVBGfNveXvavVVISSc
	 2hJCyHtFyLUmy5H8n7rpoAchSp5g4hCdMFUYhlj2E1aXKpmcaXfhaPM2KAcw3Zi7ID
	 bCLH2M6f4MatoLy+HRDGOx1jtehV6X7sVVX8UA/0WfKyKVB4f34HiIPVI7a1BV8RkB
	 MxqDSxS4YVQdA==
Message-ID: <0215703c-b22e-4f60-9d2f-e184f672d001@kernel.org>
Date: Tue, 15 Dec 2026 11:45:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/cma_debug: use debugfs_create_u32() for order_per_bit
To: Andrew Morton <akpm@linux-foundation.org>,
 lite luna <NicoleBarnes6102@outlook.com>
Cc: "liam@infradead.org" <liam@infradead.org>,
 "vbabka@kernel.org" <vbabka@kernel.org>, "rppt@kernel.org"
 <rppt@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
 <20261214171144.686c6938217ebacb28706c4d@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214171144.686c6938217ebacb28706c4d@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: i19ic7rcri7xhfiydpyk7band7ogdte6
X-Rspamd-Queue-Id: 79D4D140005
X-HE-Tag: 1797331522-535220
X-HE-Meta: U2FsdGVkX19knDtZ92WdcU9kqZIEqKBNp6Be8r3S4/YSVQeqX5j9T4Gw5q/QAAchw/9WYX24WsCbxwSo42KlKpl5qKMBoAcuHkDVMUbDKR2DYfU1j1PB2OBKNXkdO49iDXkhuqy9jlc/SwoTdmODnUr7/Rj8pOXoZIm6JX20nF9/ZqGfHa0Qwi9u1TSqXfVJScaxaYvTX7kiEI1E12h6Y+tnE2WzqY5rTNskFhsYeT5JvgRrwuMRs1P7eIJpC9NmYzup9U8hvw5YrfTh431/ygYCwkSeorw1PiH6yWrYnS1vk9P5XyKX7b1lmGS4Ns1JrWeSC8eDmXK5uKclODIf4a3Kbwm2GJxO/Xi/b4jv4WNBLqUlI37XLbANuRUBPRBrjZ17jU4yNNIGMtPiLzjJPLMonlGGmxY2IUGFi9puRvDkTrfAOrrHEYrw7qfOZITc2b5rdD0psxMsBMXxYTsZufEWQyBs3G2vGSqy8Wp6AExREp4knlXmJ/BWynopYfzH+OI7sUDNqpOSdnnrTKvApbt6y1Bkk95SyUA+5sak0KEjAzaMPejua7QmAG5QybZq+XCvjfMkPtAETb3eP4UVq1Hv3QxjlcVCPyqH+pg9sbzYdywLLoD0yswvOM3pWbtoSDgzWeQd+P6LGQJS9Tz6z7yxOuWPkITdz1+ttfEusgn7lHit4Ce0+Ve9/TbBTHO8CpSx/gbI3X+hYRzmp2RiYPhZePcAAtgYZLWaxfNzDJE+tHFRlNm1tyZIOerY7v9f7cT08jUeFne3e0gdYLm0XIB1Lx1GCf9J3JVmvv0s6zc8yKaqMlz8AQTokMQh274SDFrQwMtinSWEs19l38Cllu6+v1Yh4xv48EwrFyiR7FFakykOR5BjqImQQL3RqKpNmrb9g3DIG1nIWHU5sfcK63lKjq0tH+7ZkRmnsjeNRQb1N7RE5xGbdiGGpxBffGpghdbxjf+w6s2lbkqbiQL
 4J4noYUJ
 TRIhA4lormXvEUmGAapc5i4NhfukfeYZt7q3l6mVdLcrg2ZhvJDL2hzxdcHa/nIgT2xU3FlQR7VXUsVbKf5aMe3NYSJ1XmZhuJuTPirLBcgPHvlAtKjbN2rujq0uEb2iTSaY9lqgaDoenYhLPhQK2TLhNgW+RPwPEPZsh+TzxgHI0S6VIoImXxaIb8FvZ62wYBWQ+QmqwGcDYf3jbH5Uzspuxx7ZDOfTcIzBDf25OoHK2k6gaw1czy+mkcYdc0oVwjagUiScHXS2vsG8OzE5IBO7g1TbKIphB6ak6OJs2aYWYQ8fOGulEH2KE7hKU7KzLWDkwyVRkSySkAxRI9wBdXH0w1lE2RAgD5k/Hf7sOPu44UW31CbY6jhqc2lKWAkwHGmImherKxt+rj09QPH+/WCQ73vAxSs/ZsX6MLSAO6Bm1JjOBSLKL+vFFWrAiRVW3sNR3iesPojG5uA1vlDDlkZN8E3ud82PJL43NybBUL+ZNH8JhcNxXK34P+lg2sJONnHbxZ+FStfG3W8qH8/AJ3xMkaSygmtaaMm2Vur7s+XivQy6tMqlINtxj2/yyvrA0IYTxCa9aJ0MgBdoO15DgA6Af5UkY7mdIpqU69W7atsbPkEs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 02:11, Andrew Morton wrote:
> On Mon, 14 Dec 2026 14:46:10 +0000 lite luna <NicoleBarnes6102@outlook.com> wrote:
> 
>> From: luna lite <nicolebarnes6102@outlook.com>
>>
>> cma_debugfs_add_one() registers the order_per_bit debugfs file with
>> cma_debugfs_fops and passes &cma->order_per_bit as private data.
>> cma_debugfs_get() casts that pointer to unsigned long * and reads an
>> unsigned long, while struct cma defines order_per_bit as unsigned int.
>>
>> On 64-bit architectures, reading order_per_bit performs an 8-byte load
>> from a 4-byte field and reads 4 bytes past order_per_bit into the
>> adjacent spinlock_t lock. Userspace sees corrupted non-zero values that
>> change after lock acquisitions on that CMA area.
>>
>> Use debugfs_create_u32() for order_per_bit so debugfs performs a 32-bit
>> read and keeps the same decimal output format.
>>
>> Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")
> 
> yup, thanks, thats-a-bug.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

