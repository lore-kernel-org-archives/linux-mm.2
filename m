Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 223DA606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RG5NRfun
Received: by kanga.kvack.org (Postfix)
	id 00EFD6B00EF; Thu,  3 Dec 2026 03:33:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F29296B05B6; Thu,  3 Dec 2026 03:33:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E17B46B05B7; Thu,  3 Dec 2026 03:33:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7FD756B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:33:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0DF43C05E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:33:44 +0000 (UTC)
X-FDA: 85502008368.20.CCA47AC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 44DEE1C000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:33:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RG5NRfun;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286822;
	b=C1BXBLmGods3lwJRpNW0zMDTyODDtjPQdbz49i0z2e8fp1dFgBMCzQq3A1Lk4dq4Fll6vv
	JC3OzpGul9y27Jpl3Jx7ngWGo5ARMkFiDU9a2l9LoZfYu3qp8FsAc1NtLe8QVw9ti7Xd4+
	HMLQLRmi3drSywwPhStDCb57ziqGpUI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286822;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bSmvB4UteYmp1Og9sTVEjsimkPz76j1nZyCGecbcjhY=;
	b=4JWCpCc5JjuNGlnmlInzQQQMzYntDwcNMCgNdYSaipfpE5ulFLVzHYIhjoSS4JrrWRD2lA
	xUMZF+FyDjx6hCmfZnG5aeT+CGxtDmwKR545NY+RYDSUB5IzBrmZ3XAlzUZ4Kk+NogSwIO
	CV7uSeFO05soiKZ/8GfCss5IUP3TzjI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RG5NRfun;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61A184147A;
	Thu,  3 Dec 2026 08:33:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990F51F00893;
	Thu,  3 Dec 2026 08:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286821;
	bh=bSmvB4UteYmp1Og9sTVEjsimkPz76j1nZyCGecbcjhY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RG5NRfunO+F4qIG5FKpM3dF3gt3F+pZEVoHsP/5r+MSoMBLZwCYdnD23o0E9lAtjx
	 Z3wY2Umrt8qkAkLFZc/iCXzlqiGOCN3cxYcfj4q296herhXpLhpEYM3QAQQNgvSQP4
	 tgjEMA9/wbsrQeXgqzYprvKs4+Tz2KxbMsHs25pgiVa/A5skg/LR0CJSZrdn7OjhBU
	 vtkNRtxLcgqWlfmo9x1z+Gl0vrxDMTuoeRvh30wBJGf4djp0qadsS6HT4dsQXgjTxt
	 EzIzbycNiUv7m6IPRZPShJjziKamvDcT5Av9wE7fTlIEUllIdmxub/TG3CKBDyUYul
	 VXtU4SrNOQvAQ==
Message-ID: <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
Date: Thu, 3 Dec 2026 09:33:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] backing-file: enforce write seals and writable mapping in
 mmap
To: Dominik Maier <dmnk@google.com>, Miklos Szeredi <miklos@szeredi.hu>,
 Amir Goldstein <amir73il@gmail.com>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R . Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org,
 linux-mm@kvack.org, dmnk+artist@google.com
References: <20261203020416.3569911-1-dmnk@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203020416.3569911-1-dmnk@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: c4hui4n15bg3o7ms594aipgmjx75po71
X-Rspamd-Queue-Id: 44DEE1C000B
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796286822-442147
X-HE-Meta: U2FsdGVkX1/dtviXjDV9sR4i188fNoVyM+ngTBbfTBrPUHAW9q3dL6WnU5kuI7EXjxAW2oHRBL6e7r480GCqs9CRM/J/GAIGZt8yyEdjmjGujISWvfcp90+4MCHRHC6dUY3Tpa2pfFlFzgZzIT2k7wAGWHMT3PyWU1fJuULVVBV1feSojzKHpHg+j9OXd8Jtp/LS94f79nxF05ugnoX8x1JNW4ymSjMTxsyGCjF37KTvWEsOlH8JDXTzRxbiiAsRDpj4n4vWyr5eeKjrwvimo9nQSjdXJC1jwJxvwEs15AI6GA61J+bJPNCwtWkltMjbnUHNODCsGESoAMKwwuz34RNjPgWIVQLlEPkZdd9/B7TIAMqCLjyxAKqSNY8VZhfTLn71SHZ8MQWGMHiHymmrt98BH3G8pjdelhBiUNsH6q7iHI1bXoSif/KNNKYjzuBiIYo5cLzG7/wcr333pFVOOmSOcqvdq5bf3zD42zTPx4k5QVyJWyzuPdqhQ1Whgkoiwxh71tbDdNc/zk+bMi+CCFWo4lfBBbXhzZtdyLH1IsP/AYQ5h8R3/gHf4RI5AeDJbsJGki6GZIM2qWUhINp3A65+T6qV46/jkJtzVVafVnMRgIbohVS9/KlDr0S1uwk0hwSFgv/f+BFr8EgsDIb05PKL2Lv79CMtLqDWetWRXyI1gdXmg0aGl9AOx3x0Xhka2abTVbV2evm4lAWen47s2xhKedCLMLAm++NFvY32hlfS0Us8jOqzk+bNQlEnfdxJ/iDP28hkzmZLfoVTtMK26ARo9JuqPtrhW8677LPZfy1agZBsuCLjmMphDr1SmQD8ZBx0ogvfeJ7mjxBULteoWWIixqE+MJ25ocruRdNouIfVnCbV2TiBToFMDFtxstTZqxwo62aktwfez0MDfVAEXQRYHyBxxdDdfCo5LGrUOsqG41TaRR6laYTcevNhHZlYk0ryXcs7aR82kUA0x0J
 ZNTYWBz3
 dI9ULNphjKL3BBcbqqmO4lqtiUKlraPBYkjs+B1f+1h25UccvrVBNuRUx8VY++f9ccw02Bb2bbjVlajgy76Qo4tt3juLrDz3zuhpBj3dmSJyJFSdShXyXU3L7QhwSeceXK8ZkTpiMGYRkBdw9yJ9FRwgdPaacNE6vGraQjR8FwYdXCHTMxAi8/JJOiys1faJd4EiN8ycvm/yAQz5vTAqA+iUo+WK7Is0KuONb4XIJ/dunnIMe/CLFUrdMcdWtVzwmrxamAkaFY4M47P273F5lmU2+8Omr0rGFuMZDJP9PtJl0HJDIq2I/3LOa1hSu8/1LRzelSzC73K/h3oRMsf6HCcYqa543ylHMGVzNKTXGjJU56OoYRskjjm76l7Mm0U8qptd19hSwmEGL9JXUQyyCma4ocQbk0RUNcSzkjn5Mb2F97m5C4ZFzpbKfHF91i9KkbdKpU01l10N0StE3GJcCqahl22oC94QGUi6xKkz1fe4GJ476d0L6jngNT5xI2vJp6lP3wJvbhio9VPdFXZmby0J8b6UxGs5Nvyw+thKJHIT+l+75O2PBb/BFveGe4gPWYjyoPnqpa5d0Z4noffgriDaEz3QMrUBJszAz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 03:04, Dominik Maier wrote:
> do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
> mapping_map_writable() on the outer file before calling ->mmap(). When
> backing_file_mmap() switches vma->vm_file onto a backing file,

Ehm, what?

Lorenzo am I daydreaming or is that completely shaky?

-- 
Cheers,

David

