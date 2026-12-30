Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C207606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBp2tF+U
Received: by kanga.kvack.org (Postfix)
	id DD2936B05B0; Wed, 30 Dec 2026 15:09:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D83596B05B2; Wed, 30 Dec 2026 15:09:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8C226B05B3; Wed, 30 Dec 2026 15:09:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A08296B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:09:38 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3A3A0A0BEA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:09:38 +0000 (UTC)
X-FDA: 85601739636.29.F503B9C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7D10E1C000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:09:36 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YBp2tF+U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798661376;
	b=lZDoQYR5v1mEaa4MIBrCF15tDBVtxSdPuJ/ojV1B79A6JfNHj1xKwavAEou4IFP1PQgw5S
	8HkLeX7N5fm/sjESkSghElSHR/IC1LgkWflRl66pSN+bel8onJPq5Yu76newVE1ZSAKha+
	AeK0XRPPXW4qf/bgl4sQc1GZGktXr10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798661376;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lsSb5eqoDojKTBQomMCwSaoXqWZtg2t1a6WCGYLtNHQ=;
	b=t9jEzyEMILdDJ9rM6wosyaL8aKPoSi3kr3ppE+3RLDIleluTsYjCbRE1oB2I8frmUpaxsy
	7AUQfvjKUzYa8HbQNk7plnGe1Ns02y5vBEBPMAvRCttzD4b2O2py1gVrKcPo8+ZzO1qNKe
	oDwaDuDoOo8ZlFYY2ez8TjmptsHq6yM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YBp2tF+U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B359440278;
	Wed, 30 Dec 2026 20:09:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220A91F000DA;
	Wed, 30 Dec 2026 20:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661375;
	bh=lsSb5eqoDojKTBQomMCwSaoXqWZtg2t1a6WCGYLtNHQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YBp2tF+UIBIJLHnCSOAqiL3sgc8L0i4SKBVxIIEBJA8e+alTJjfk18ej+jaeOh3BK
	 4jGH4AjBJqdt16dRLZYAuPChQu35LbmvttSNBmXEMCDt9gc5cFZ94ybQeoQ+Z2IPAg
	 Jus3dDvF0EGlbgPGAWtE8D9nNwvCEJRgiz9LE5AeRjorB+jLDpyKLpZ7Xwp/VBnF8a
	 6HX061pzyvDDCUqpzST5pmQ54n/rH4f+h8sFnLCeuNTpm3wTKlNivsKPVcKKf6+crG
	 MCSOHvARvdyY1vY+WuAFsBf1qQ27UV/lPQdkPgMfwtW1Dh8UdmPzq7D8K3+xjULTQt
	 ACE++cXAWXnqg==
Message-ID: <441daa13-9df8-49fe-bff8-f1be9dac7a18@kernel.org>
Date: Wed, 30 Dec 2026 21:09:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: Build remote string copy only with BPF_SYSCALL
To: Paul Menzel <pmenzel@molgen.mpg.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Anastasios Papagiannis <tasos.papagiannnis@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Alexei Starovoitov <ast@kernel.org>
Cc: linux-mm@kvack.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev
References: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3wstbop8f3we5cnr4zpf7kf8xkpp45hw
X-Rspamd-Queue-Id: 7D10E1C000E
X-HE-Tag: 1798661376-404987
X-HE-Meta: U2FsdGVkX19fj7UcD4ORy+G/1ohTyPAlKgWGIuVV9Enfjmqzs61IhUgSYrvZZK+WOoPeFsiDoFigBd4qFRwWyn8AFEJFfS691N19+hbfFczkSVmR51IEip8of0tB7d71khk9E1w18Ank4sLfYS7f5IFlGZmSgIbW/fE8MDkCBmQs0CH7+K/KvEkoXl2MGTjv/whnLuuqBRv5ABAhknXeQe/YGWrw/8eb9NnVqS5R0m8BEDYlLJR6BES/6ZHabbAdIoDtopxZX6xSNzERTwy30jaLKaKy4ccXvRceK8BJKJPzKAKX6kp+b3c8w6RYSoBynbbFxhNuy9pqU5pnn0Q7oPjfFrrTAPtvPIqU5jMHeQ6vslZp48WMh9CRoHNx4j7MafwmbzUUaZePEymaHNgGsVxjJDMHXehdQNTLUKQ7Nlr++0tKpmawxtrPWQzOdhw6/Dafjlftzv1c/qYdVLnAvQJE9hUZOT5Kv2yUw5KySOxt5cC55AhquqItgo4zaTw7I1ldI4WbxPINYHo5PnbM+IxjcJpw42o8I0fjfjFVtvCEpc/tKvaKFU4WT2MeAO3KhE96tay10QTMxhWEHLgfPCQCk/3tSfKToTyeWrjEbNQEo6hs42JtKiYJBPy3KiYG765l8iLPE6AZfaQA4EKmoCR6voEiC5NMtCbWUD1K4NW4R2Zv/i8cdri4LRF5ePP0u5m+ojuyMATfn0oSSK5TnDqjBfATt1ibMiONnP0wYTtRUW9NU2mp5q0ke8bGhORgSYGB4Hjkir4Gs/oePcXsaIHRdae36EBQ5bgPi3OBpj3LcVncHHoSYuB8fJzkBRhyb7DxrtyoZGCz5hy5Rp27Xg2seYRCQWNj1PipulNAx2ZameAv8UGkobOG35EAGL1EhEQztHa6p2UPd7nSgoJUU1RVqgrsxmJqdNFLgGFs278hAZgBDYPv5PSQL8I/HiGlGC0oq9hzSP6CmXFxUk1
 I0B1ZLsD
 La62Xr3nhnttix6HpKKSet9854Och5kok8mpPfpP8inqAC47FX8jLsa6dJo3mGmuYuE4AflprndUJl/BMCNHTF9U6BBacjH+ngJKl1vtBhTmVLGa/pcWF/+AQSKagmLcuPfbPJ2SlXOgys4CB3998Z+AuTDB/gEUdbWgGp9RSICVnU26JsdpQvkDCFGhUw9dDkn61bkpwBqCAjdOba1jEEFWiwcQgbDzY2ssEWWszAizYoWr1+2hiQJexR8DeYw7RIcVORPIcvB6OcFlf9cGlmu3hk746U0F03QB5YgD4JyC6xtGz8W5X2z3DyH3DE49RMTFwyt+z+zsAexVvZ3Pnqpa3xrzQ9kVOcFosutQGvFSzEpwfeYX5qWvMoVUOcS9qqrGm9imLQ4DIe74lx0OMFhQSai51pV8BZuyM2bcHRzGHrhsXi1iw5O67w+j3mOO4W0hBpWhxhrkLlID100JyycM41YROyYwgURnUI6W3B+WH+jLf3H5stvxNdgqWNSZ4Ui2Xyqh/7SRmBdEbpdfE3oxlNsocJXbeBbIWmjl/tX8/mWGOmgUnv6+8iT9BeYs+2arcEOMoxOFxG0kiRUAqGhHs2IVIqQ/PhK6V9ckhTn2a+SUMcgUwFBLYSat0Khe/iraY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 12:38, Paul Menzel wrote:
> copy_remote_mm_str() and copy_remote_vm_str() are only used by BPF
> helpers, and copy_remote_vm_str() used to be built only with
> CONFIG_BPF_SYSCALL. The commit adding copy_remote_mm_str() moved the
> code and dropped the guard, so kernels without BPF got unused code.
> There is no other effect.
> 
> Restore the guard, and cover the new function and the declarations with
> it.
> 
> With GCC 12.5.0, this shrinks the text of tinyconfig by 400 bytes on
> i386 and by 512 bytes on x86_64. For use cases like putting Linux in the
> flash ROM chip, that is a win.

Sure sure. Who cares in real life?

Also, before you send anything else, I'll point you at:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

