Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 716E0606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcdRcS0v
Received: by kanga.kvack.org (Postfix)
	id 720C06B05B0; Wed, 30 Dec 2026 15:30:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F8A66B05B1; Wed, 30 Dec 2026 15:30:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60E8C6B05B3; Wed, 30 Dec 2026 15:30:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E6D366B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:30:03 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 55A4614016B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:30:03 +0000 (UTC)
X-FDA: 85601791086.29.B6FAD14
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6CD74C0006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:30:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HcdRcS0v;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798662601;
	b=CpEl7xC4LFSNrf6EofHElB5UbNkEETipnXmKkJ362Yc75hD+dVbxKXGF82dJVkQoDCHzla
	kkp11ShdNYaqvCLIt3c/heH+zIXbnHnmzmVhPyume6G2UmenA/pPTQt1VITpCIg3rrFrAu
	jkdd7+6WVuj7j8TSi+C0ewlfBFmYrOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798662601;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dvQKPC8xzGeU3Nk9CDg+l+3rtvgOfAwlTUiKODioak4=;
	b=RFAPvy2cRazzkkdGZYyi90y8/xEnSjk0POtgBp4r8/UF84CtTmypzTtZJGH/ZtXaApqmzF
	4MUlpqFJQshY53gWvTt7Iq2NBj4+UjdlRjbzGQxPLBGlIpoojbDeH6Tys3S/gWKz3/81jv
	nyqVkzkssKhLqUpTWvkLms7YmRm3Slo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HcdRcS0v;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9EED042F47;
	Wed, 30 Dec 2026 20:30:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679231F000DA;
	Wed, 30 Dec 2026 20:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662600;
	bh=dvQKPC8xzGeU3Nk9CDg+l+3rtvgOfAwlTUiKODioak4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HcdRcS0vI37z3yrvNE/X44x/cyYuct+1n0224HbkURm46a8y6oyRRawQ3oxgjQFpC
	 QUF0CwU5PBnpArna2cwnOv6p4d5eVgfXxSPgcNzIyWUQ3zWqGpMOU0XCCMdJAxiM4e
	 Ws2QUqadlYGfsajRGErbWwRehKK4HuxpzQOBd1nKR6TMSEUuhYaIBEqziivjgLfz0c
	 QOWsjJrDi0N00qY6JSlaFReZlaz0zxJhXHn3PB6gaKsM/0a/Ol6j0IgOz7Eys9Xv/K
	 UlbxpCgzd/wbafWuUQbsrBNCGqlf+3gwuNf6yAjfIjFoB6m+JGXGKNOKW5r5kCzMcp
	 73DO5K8qjt6wA==
Message-ID: <a32818fc-2772-49c9-a7bc-c16c70571289@kernel.org>
Date: Wed, 30 Dec 2026 21:29:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] mm/util: overcommit updates can invalidate the limit or
 strict accounting
To: Rahul Priolkar <rahul.priolkar@asu.edu>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <6b352048.e81e5506.3d33.b9d3@mx.google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <6b352048.e81e5506.3d33.b9d3@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6CD74C0006
X-Rspam-User:
X-Stat-Signature: 9qpub35zj4rtowmp8gcrkh1icin5dwtk
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798662601-348517
X-HE-Meta: U2FsdGVkX1/7+nDDsJMLZZZpD1rp/8B717u7xqKH2KEiAf9dlwNi0P9WrLel/xmz1AOrYynaissmd97oR3SbLME2i0Heem2ul/0atnHTrF1RcbQw8brGyu2Lh+80I2NK7yiKeciTeXPaAotY82vbkg8h/5L6vtAaiTvHyiV4WMXXQQ1Dv/R0xsJnRpIgCXhtbnhmH6fzPAR756dVBh9Z3QFbjhrzvnLjq2xUZ1xzaYFGPLTCy1CsC26DX5XKNsGPX3xNYgQTKFJTRBNVX3Ya8TGIKeAQegMFGBGuXcaywAUefvurPrGiXzXHva5sd++FVmaw/YB2sWYb+OCfZ12hMczaTKlW/BS3FEMmFQS0xb9X1NkRuLML22+glbZ1c5+cjGjtqDfhBk7LuYF043/lBjMvmHMDcwdy3GBZMEnBOjvsk/D5fho7cu+fMzWhK/mV+0+RUa3sRy1T/1Rcm2hLVb0HNUNxi0Ih5kQAvvyC67IHZlrzXG+pXqGoUwpmGnvncdwm1VRlunTGpUXe+bhD8Twnb2r4S5WlG+q/JEUS+hIBd9FsGjexXygTyv9N/6VV9gdJAKtXm0UVDf6YfBOU5EiCr+MzjMkCy1Iy21j0ZJseBg7GYp87KrnMMbsV50L17kRzKhQUoDDMAu2mBKGA1i2bHDQNltL/zmd7hMnEng0UZam9F/hEkzYx17MJXuPKDw8Xy3UofJt+aIUcXVGPXVUwY7ALX1aj4SeumCD+O0u4esE3P42G6Imlpcc7AdsowTdMNXQ1sAX7b9nawqsrQm9Y9hmZiBtgODg5O6B1CYKmcgzZe0eUspVc78/Z/fBCg1YySGEsDJsJoQkV3DI/mNxLjFIzdp0zl24brIr9bVQbexgVvhIzMSg9i1olKdILrMTMkqufnaPALiIuIP4hMCw1UnImRvSkcwoDCoGWrvATCcWVHngtInpfjOlSbTRLPAIhNKWVgcND1n+P5iG
 WBaLGQnm
 aRs6Hdgqd77vRJ4U11pxaNVt5CN4N2LrmJ2UDGCfdJwOVWG0NZtFhc8Xi/rFLvwfdacQjF+0iotoGRi3yrvzHp/gMP64SWO5tktLLFTJmLDNzxQPtp0L7URxZSva4d/rC4VMdLzirq9f70Q5OMfnM+Oe4i4dxzivYljLp9xEZ3+HiqHFCbB+QtT4p/Sl5IcG3+FcgNo3r2LbfmrFNTsSV00vDaizasrgMvtdvhs6+kzT34n8/TwupC1nhu95XhZJqtN900lO0JyuFlGUgAqw+fHn6d91JBIInD9MOe68xTw8g1ejIaNQTguUNqqBhBRkV/tKX9RZe3z4NSIPghzq1ZrbTIf7JQ1lbpql8cKkDXT4a3YYkx0BdmPwqqx5WzkKHjxTOsmKVOtd8SEoT6Hgc2wKSIP7woLGwoLGQMrioKZd5/8Yx2vwavMRzOaSv4MLXOwack1zkUDi3po5y8ZYYKggcJL7Y0uIjfAGCWm7kUEcjnN4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 16:16, Rahul Priolkar wrote:
> Hello,

Hi,

> 
> We have identified two races in the VM overcommit settings. Concurrent
> writes to vm.overcommit_kbytes and vm.overcommit_ratio can leave both at
> zero, and concurrent vm.overcommit_memory updates can leave Committed_AS
> above CommitLimit in strict accounting.

So you are saying an admin can shoot itself into the foot? :)

Why would we care?

Or am I missing something and there is a reasonable workload that triggers this
in practice?

-- 
Cheers,

David

