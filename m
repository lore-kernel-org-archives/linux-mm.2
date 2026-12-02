Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59471606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHhabhzd
Received: by kanga.kvack.org (Postfix)
	id 332D86B0631; Wed,  2 Dec 2026 08:41:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30A4E6B0632; Wed,  2 Dec 2026 08:41:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 220146B0633; Wed,  2 Dec 2026 08:41:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B77916B0631
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:41:04 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5CA741A0319
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:41:04 +0000 (UTC)
X-FDA: 85499154048.30.E760DCD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8657614000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mHhabhzd;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218862;
	b=JO/9ueDrj7jcq+cdivag0tEcCouxr5y5rtqqxyzAknSxLPkguCj5zkyK/31tUqU0dIVx7s
	4HVoWnT0uaPefdit08O0xIIYXaZ3JiYfjQUOaK2oANUHB6YCL4XJs7clmD5GaCKt8xjFX6
	ePBBq3X93jkB03/ZcXm9OdpPmAHgdQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9TM0yyhTTGVh1LxSaQDIQVcSQKlwBHUSNHstCPlJpZQ=;
	b=Q7Yge23aSZoVgT+6jn9lR2ZXoBZFKDdpW7EVYQ7xQkUmmQ2raU0opjKoroO8frvAG4m/YK
	65TX7p0byXDTLrTw7htttSOKFsNcThloDviVe5mQouAVuDn/aol3475OLXG73wXYRDpPxo
	DjkPJY62zdGBjn1bGoT0rJWgW4qsQJI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mHhabhzd;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFDA061F39;
	Wed,  2 Dec 2026 13:41:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29811F000C1;
	Wed,  2 Dec 2026 13:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218861;
	bh=9TM0yyhTTGVh1LxSaQDIQVcSQKlwBHUSNHstCPlJpZQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mHhabhzdydNDvFhzpdZypA723HznNYgbQ9oRv9KedYqEGGcZr5Nt62Y3jYt+2pTOh
	 c4GbQLQGjPfj7Ll2tmDjtvszxsL1AERLsjh7lTyWCCn0Hw4k5rDmNfy6tv+HLYNjlG
	 /tuZARqKE3/07cMbaqcpgEB+o8wuldvCMalF4bWtfOKEThKoqTA+VPP6wye8LzBOOI
	 kVGetemPKu24ZcYn3JosPLexLJXNbMasnlke9No7koJhJ9+lElbQi1KrScIXJL4Xuc
	 MQr5Wp1c8zVrtN4cV1NyWNGMLYXvAr6raAUJ0hDjWllmgKGub/LHDCwR7ikwxMcvcw
	 S3FZL0WVUybkg==
Message-ID: <b1f1a57f-291c-4543-908e-20f055c60795@kernel.org>
Date: Wed, 2 Dec 2026 14:40:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] tmpfs: escape the space in the mpol mount option
To: Yifan Feng <evanfengff@gmail.com>, Hugh Dickins <hughd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261202001843.71256-1-evanfengff@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202001843.71256-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 8657614000F
X-Rspam-User:
X-Stat-Signature: 3fnhwap6jycdogc7q6cgzeet6ouddhou
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796218862-586404
X-HE-Meta: U2FsdGVkX1/OJTgEQszmSM3TpgXJjuI/tSXOc7hbuCpnnriUDJ/qWImQeiA9Tah9/SdlnmG6/3ZAXJ+8zaa24nHmbs+rf373b0YUMaGTc8AAb48LXS3SRiFz3rAfpB5/7OxSjodA1Gb9cWBC94upnftpLFMoOh8+OMrWlekp8GFAKGHmV3Gw0Cw/CkBVLm4gajASLW0BVSoWeJYr3ei2og+0y4WDg7G/nZX+55vEQIO6BaC7CJj90AJfAMD9r0GGmI0zrIZM3jCaRXiOMrK7EfPDFeFxEK69fGZgnzL8gB+nzJEBnM5kD6IdoLWbWa3gYf9T/UkK+wPS85i7sFTnK3Ef4aBt0f2UP6hgZctmbgSetZprvTh/n4TkaZux3vcP2iBx/e7kgzxIRF+gLP7jQYAwHuNzesZuOrf5ZpakQPTKvtExaDNxw563cEKL9B+V0YH1zVoc8wgG1bgWQVj9a6I7j/hPA2PZ9Ls+U0WsAqKoycYQsESvZj1s1MqZhEGoWK+1qQtKQynE73Ey2klc1ZD3767/Sq08jdaWIKat0DAfz9zIG5XnJWJkS5ivP6DLLdVi9qXx7lwczim8MNR2C0EElZsk+duoMkq/G2Fp62QAi1ISaN0SuvuBH3fPh6mpBuR+pFx9A+nsjg/tIui7KtTFj77atJcuqycJavlcN3QDZzXlDFXu1ajQXbW1lHr8DTAAVRHkkZuTBxfgU2oG+7m7swjjfmIy7o4ZICpLbXgAAMjk5iCaeuDOv6L+PuErl1ymcS6s3PC4wspgac0ju2UpDsDrTcf6jq7NYPx802yYHXKDVm1n7yYVdchTVrCNB8Dl6Wpsr+Qj66TFg4regI6w8IO26cIP6FN8nDHftiWkP4YeandIC0AN3L5hLc/WqFOgdgI3WBq2VCTNj5k3bvqmArY2NWc+3QW3S0eOno5IsKY8CDF4Uf6Kq8qw5ingccsgqnUn40NsHusCTtS
 FAiWkwKm
 N25fePQ+sRKiUEQW4bqg6ysDCrbc6TL++lt8Em6ltpVWUvLRFuPX44dAkSq6EA4bUwLwgAGNqugk07f3Gl1hW2HpkjYuALGq4dapz5+7GODaKO7TaDtihl/jbFyJLUhhkwEKOrgvR5NpzKQ7/fiY9yVKeMFHto8dqjCnsuYk9Ca5FPo9BwrRslD13wyVdTUZqPb+s8eMgR9sUyfJpv8q3p+T44KKiBp1Lzazq5gjf+422u+dqUnbG8ZMU5MVn8aN4HcrNsi5teG+IpqCelj+zUnrn8bRdecJTc6idLliPr1uS9uLbu1hteL2UQ44yz0lxZxq2Xs6vV390AUbQPSz0xhqdNpLoxgDUuZqgb99LEDqv/sqe4LgRrwOwMgmnGDAw5r+GqAC/Wuvr8N8VvaC2tunjhDFhQmk28C/wsvYSKRY4yQSsQw1xPb2czTlO9Nc9e8eaktfLMWoEEr8Qn3TRaZoOztxQKzoJd68zSg0HuMC150jhI9eOu84rAoVtOa9ISVcZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 01:18, Yifan Feng wrote:
> The policy names "weighted interleave" and "prefer (many)" contain a
> space, and shmem_show_mpol() prints the name as it is.  Readers of
> /proc/mounts take the space as the end of the options field, so
> mount(8) reads back mpol=prefer and an unrelated remount replaces the
> policy:
> 
>   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
>   # mount -o remount,size=128M /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0
> 
> With "weighted interleave" the same remount fails with EINVAL.
> 
> Escape the value like the other fields of the line, so that the space
> is printed as \040.  The mount above is then shown as
> 
>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0
> 
> and keeps its policy over the remount.
> 
> Fixes: b27abaccf8e8 ("mm/mempolicy: add MPOL_PREFERRED_MANY for multiple preferred nodes")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---

I guess that's ok, it changes something that was already user-visible ... . I'll
queue it but wait for more review.

-- 
Cheers,

David

