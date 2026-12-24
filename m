Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65160606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2Qi+7+d
Received: by kanga.kvack.org (Postfix)
	id 841F36B05B4; Thu, 24 Dec 2026 08:54:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F2636B05B5; Thu, 24 Dec 2026 08:54:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 708136B05B6; Thu, 24 Dec 2026 08:54:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F7076B05B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:54:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8F479140C08
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:54:00 +0000 (UTC)
X-FDA: 85579020240.08.CFB93F8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id A9FC540009
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:53:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o2Qi+7+d;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798120438;
	b=Mt33l8fsgH/rJG8LQfnglRqKaJ9rnqlglIO5tRGtTq4Tu3DV6lCDyTIhu+IKG8hg0sGy0y
	3F3MI387DU6O9kUpc8WXVp9spQagbVuN6nG0yzxgrmh0W6MDEKIUIrzW9jkUWNKySdMNP9
	Frnfav9kHCxyZK7bl3ruqlv67BuTLX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798120438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xxD75w5U0R+E/HKT2UOmEitO9k1oIat6WIIpn+APKdg=;
	b=tRM+lpvXVliq5ZE6ktikZLFckLMKUOx1m7vVMLyQrrQnB3pRQbgWGwWNelcRY9WQxt2IlR
	c2qLTh3luIQ9XQMOEbCYS4+seXrSrh/SDhAeiCovyJCYU+5k+GR/IwbAdz1rOKJ/vDpeUV
	ZweyTf0wTA6lDXgEIu1ZGrrPdPXxNCQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o2Qi+7+d;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6F6740B50;
	Thu, 24 Dec 2026 13:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADCC1F000DC;
	Thu, 24 Dec 2026 13:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120437;
	bh=xxD75w5U0R+E/HKT2UOmEitO9k1oIat6WIIpn+APKdg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=o2Qi+7+dmxbLMAtUSvHyTs5Urz6pID2c2rWZ5Yhj0SKwOmnsAOBMVowYUg1CwwFwe
	 PkfJVapgqaRE02tLActJ16IzIyilDeQow/t06j2PRFipOyi5itT7TMWWCszE9VdqhY
	 wiV2XjJItto8bG6r1tjokIpXcE1qZ/nwpl0C5eF+dbAwYx69rMzdFBHg2r0TGLfmGT
	 ya6D5aWxTGuL2JvhnLfwhW3ZgIOTsFKgnBfniOxolaVOMhQ8VbBPsDrz1l08hkGpDK
	 UG9RMpSBDl7KTUfIqBYDwryh5Rnwc3C4f5ZLygvGjPaXMwCMgvFVDZFL5JXKqLVQgk
	 yykP1exoqr6oA==
Message-ID: <380bc670-d771-4268-a9f3-434f0faadc65@kernel.org>
Date: Thu, 24 Dec 2026 14:53:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/ksm: reject a zero or truncated advisor pages_to_scan
 bound
To: "Xu Xin (vivo)" <xu.xin@linux.dev>, Jinjie Ruan <ruanjinjie@huawei.com>
Cc: chengming.zhou@linux.dev, akpm@linux-foundation.org, shr@devkernel.io,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261223071623.1954855-1-ruanjinjie@huawei.com>
 <ayt6tQmGufqOHFbX@dgvxl46587.localhost.localdomain>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayt6tQmGufqOHFbX@dgvxl46587.localhost.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A9FC540009
X-Rspam-User:
X-Stat-Signature: 8urcsausxazsuz6bsn8geagi4zqyieki
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798120438-122215
X-HE-Meta: U2FsdGVkX194ZUXE8B4JIZQATgEJ8AR4ZCH6S6DVitXNuZEqEvj/TQSKxirhi+72g6Iyv4TuJ5p17twgcm3FXewEEKAEKx9NPTYICjs2gvlpCtboN8pHpNwI5piiYSCr07K7UpKvrEPHkOEeX5+ZrmnnOQUfpRoVAuCigh+2WgFJQkFibkcLqY9JopASx5ko4jr5eU2dV9XNaP9VLCwN7Cn1vYfbp3getGW/HjZvbaZJWJmGaqIAediAhDpBF19RyKQdelR+4nBRoKYCs71eJ5c2YLwtd967Cg5aHe3TxVEayZG8nN3lCic1h5ln6e6H1zK2DQQMB13VMqzAF3fU49NFpMlgRmCRR7vAHnlT+M8BOVslXJJUEWhvH85ukqSon4jZAfiU9X2twEXOLpRciQjBC6KjX/FCF9IzZdYuUyQSi0jlmi1DxZxX1vqmIR2nxSwSE5RfZCYaoRpFumn6S8AOim6uArmbtfvm1QO0sG8hrDhJHLRVHBzOjvfpPv9581oVzcZJPUVyrDgESXUL18w3h/HQQ3e1DrrFanyI7MXp61QmDv4yLnMN44S+pgWzgCJirjiMZ6iCD5bNYZDvIRdBEJ0Y+qMY28QBkv2MpxHrgf3LhLgFMR1pBVXoN1DKtMPBILDMYulAewO18UeyQVinouNEuqgd1vH//MfUKmxdr7PIwYthrXX6rvBCSjI0R9Cy12vccpFg1aEPArB45yNaf1oj2esrulO6CGUSjCkOSNCdLZZ+7M3OVj+NBCvi5WN9Fzekswt1l+zfwIsXtiLWCwuTMRtXZ6prOfZXUyP6Xkg1Tarm+5g4l6fbnGihTSUKORETqJMnfMdb67ZTUimxzIrG52Phiw/Fi3yM/Ff1InGG6X3EVqG8w0sqybziVH/Pr0Wgq8F7RD7DFodNB2IFTQRkqpQ4wJsN9WTaFGUAldlkWyv+Y9mDjRIYGeyPQQoRHS8yRybbp4IIb/L
 fHozD1EV
 xyJ7bU4MoAEjXqkV5D8siieWJf2EBafJxj7bqFRdQlcKwbWV5yCxOCJnXihLh+rRkHzAU8mYtMfnkthFJoMHNmA1/fbY6riHSkcPNUAcmDZBuMP61eC+8VTcP6J4k/BZEn3VEdM8BtPJJ0GxcAewgvfyGMY6VsCmcIj55g1dKM+IGYOfK71AUs4Ii0YLyki8a4hHJkRY4THsRWw1fo2GTaEZ7FNXXBzkjFY5YOr8EZ7dg3vEs5qIcCKp30niPMzOGv+Z1xglU2N2smeKcZynm93BdWDomACF7GfkJKtpQVElw3HSEOuU9i8GfRR9es0tHaYXOPXAumwCGOjQATNB2noWodifXwsDabKmWV4C6rdMzbHLCeUpuk9R/U21LkXFbPCL56Ycq9ZN33/thgw5FudDEaCEP9Fcik0isqfVOHRkpZOuUUT6VRhWgjDTMCYV1l57MAifVgff/ox97ExRBZFqmfp3cjyyOLpT5ZCUTmYSOpX7PQaQ1Q4mFK+G0YpUEbX6/+pPvDqO7546taf//iCs/5QvRpfe2pp1aaL2i2bH9pIftYbxPbdmoIfSE9BNBO5M8iyvtFoZVJqg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 08:39, Xu Xin (vivo) wrote:
> On Wed, Dec 23, 2026 at 03:16:23PM +0800, Jinjie Ruan wrote:
>> The scan time advisor only recalculates pages_to_scan at the end of a
>> full scan. Once pages_to_scan is zero, ksmd scans no page and no full
>> scan ends, so the advisor never runs again; with pages_to_scan_store()
>> rejecting writes while an advisor is enabled, only switching advisor_mode
>> to none recovers ksmd.
>>
>> set_advisor_defaults() copies advisor_min_pages_to_scan into the unsigned
>> int pages_to_scan when the advisor is enabled, and scan_time_advisor()
>> caps the unsigned long pages by advisor_max_pages_to_scan before
>> assigning pages to pages_to_scan. Both stores accept zero, or a bound
>> that truncates to zero in that assignment. Reject them in both stores.
>>
>> Fixes: 66790e9a735b ("mm/ksm: add sysfs knobs for advisor")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>>  mm/ksm.c | 13 +++++++++++++
>>  1 file changed, 13 insertions(+)
> 
> 
> Thanks for your work. Make sense to me.
> 
> But Just as David said:
> 
> "we're closed for everything except urgent stuff during the holiday season, please try
> again next year after we had a decent break"
> https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/
> 
> AFAIS, you can resend it in the middle of Jan next year, since it's not urgent.

Yes, please. And also re-think cc:stable. if only an admin can shoot itself into
the foot, likely this isn't cc-stable material.

Happy holidays everyone :)

-- 
Cheers,

David

