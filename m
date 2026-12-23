Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CDFC606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMlj9qtU
Received: by kanga.kvack.org (Postfix)
	id 7E44F6B00EF; Wed, 23 Dec 2026 01:26:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BC236B05B0; Wed, 23 Dec 2026 01:26:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D2476B05B4; Wed, 23 Dec 2026 01:26:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4935B6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:26:38 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A88801C476F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:26:37 +0000 (UTC)
X-FDA: 85574264034.07.BF90B01
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id B6F7640011
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:26:35 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EMlj9qtU;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798007196;
	b=mP/d3dggusFW6PaWr1wFekNiMYMR9gLCHqywhovFAHSzJukkyFkk5a703gM5sdc107oWZu
	2jTyyevrxeM6TVzzrN/e1AIY+P0BwExGMXKErzp7nDFRWqchub9EfEXP9fLo9xd2eqks9d
	Ah9RfwQoGWQFDdx9PndJ5H1DPaTT2/0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798007196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R+qg8cin+pRx0sMnTy7qlYe5650xZ2hnFC8uF5i9DDc=;
	b=GwNhjjiXN+nW9OAB33I+XdcOpk0yO6t9HigPBNWwj9YsUrwJ/OiVBUKuGTVxEO5tim+R0t
	9utCyT6AoOO4EBISyI7eaxuu+cKencbm5IBEYiLrooiOaaaFy52145ELfswjqBuFDsq/W+
	EqG5I4LTlEqcNoQJxo4mBWvju+0tye0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EMlj9qtU;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B654144555;
	Wed, 23 Dec 2026 06:26:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659D01F000DA;
	Wed, 23 Dec 2026 06:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007194;
	bh=R+qg8cin+pRx0sMnTy7qlYe5650xZ2hnFC8uF5i9DDc=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=EMlj9qtUPeVfY+Dlp4ZoYvW14WgUMRGerHRP29TEFrevdSTKx0vh/tZ/5k+e4nTsk
	 2AIT4td44zicHhbMomJ7UVzAqNRZBA8jvdp88wTNgywM5SOd8zn+tuHWvSREgUHEs+
	 GMNPc1U0mqd2OH3X666wLOpjdo8Fey/g6/95ebAUy4G4IifHhYUC6dyovyRXPN0JJP
	 ye/PhirjEmS0yG5RrjWyrntryqD1H3ltbJ+ZHaFRz4fgk7023b4Wcc2Bx23IIHbMBv
	 wU1DwYSxthuFFvAZgkWXlkQ5dDB9aUbUJ0ktxHEsmrvcfQzpkS8ArtImzdyX9L42CA
	 o0ijil5TEe5Ow==
Message-ID: <0c45bbff-25af-4836-b46c-1254b5e660c7@kernel.org>
Date: Wed, 23 Dec 2026 07:26:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mempolicy: fix TOCTOU between access checks and suid
 exec
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Syh-Xiong <1850029304@qq.com>, gourry@gourry.net, ziy@nvidia.com,
 akpm@linux-foundation.org
Cc: joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 linux-mm@kvack.org
References: <tencent_B481B41FF2D3D7EDA8645F0E6E5CD5D56E05@qq.com>
 <c378c438-7099-4003-9339-4a814bf5982d@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <c378c438-7099-4003-9339-4a814bf5982d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hcpbcsnnhi146hz5mbj4d39gqcx8jzs9
X-Rspam-User:
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B6F7640011
X-Rspamd-Server: rspam01
X-HE-Tag: 1798007195-40043
X-HE-Meta: U2FsdGVkX1/MWjzmRzTMSE/raAz+Y7xzIeZqdlnUSqcUntx6QGlCOk1xaN1r3AcgR5GeDjb6Dq+7EmsHzj+ubzzGxia8opvcBIu+6CBssx74ed91FXdm6AjvaZnjtGsue4zqKuSMAr9BMENMaK0is0YUdlBQWQmEoqIL4vMuhT6Tbr4l7mwye6WHBN2PM5AW+BX3GXmN9T0iAxsVW9d4Ok7Hkt61P7uVsJAA1+rXfp2dCUfInTLLrhDsQSFX3Gx/jOcNxEwh5XYjtpKx9nEsLJNTKWoubRom7zSLMbCaJLhWpPlOp38lhSHYsSCVpmVpTc/l5AEx+9zymDFgenIUF11MUTSH3vkR3fWMB8k/OYh8dfpqCPA2yQIw8Efj4neaShsoJn/jk2nIaqUvIBjrajqjjpNCLIk0LDsSLwISM0R+pjBYPTGZc8Uorf9qDfYy5I2/9rpPCYVYBtAWlD5eCmwVaYBXG1FwVWAblcjj3cDTAFhhcRnMCI8V52dJP7RaA0zw8qDGDSU7pLr4UUsTESJwG0T0ZxV+LLbqb4LT/tmAyA0UjDJD4sTcA6sCQ+MfaK6pddsex0Ui74sDElS8zrnlYrnQURTnfcg2r8Ka4qWcbrzL988hV0ug/itmSVvrYQqVAP95Y77icSi8n5A5G+hrBOoF6M1ziiFjAFgqpLHYfk27ZuUVjVk9O3EwhI4nSlEfT6ESqXJVlngZfnAPrktAtCyb68QdVvr8qPIO4axZBKz2ijTSugKaQF79eJwSZ6DHlr7On5DgsUKDsE9a1CPG93VRls3pVh+4ZtDQe4cguTydyjht+7kPzLO/EafCQr7v1eSGEclAWj9XBZqPP3ApjC2mvqOCUQRmooqh8TbqcS/ZwpgthrPR+fpYOLjIX/NB+ms37zuWrYyk0gWeKsj58Jd0TO70LbNY/qvI8fDRd9xe5/joj8utRVwsH9nx9l6DcGsWwDzIrt54YKQ
 SkV+2hsS
 NTQDxVR2ITxSIcHYvSH0BV7jhmRnbFoMoq120+ns4P5xc/uvOPp9U52/vGa5y/rYHFVIVZPENn44eZ4fVAfZ658bmNnFCRh+fWhhZGxiYzb/1Nm87iNEbHMhO4O8jBOaBA7Z9YB8rie26KXvX0KuUwXoAYkoGgrqpEcwBcjA76JYPE3meRKHitiz7+X79tgNu7uRG6RFTKZ1QDLMLeypOR41c35V4YX4+hK5JIwP+ojZw/FaJQWoJ0VaqrH8X27apXQ1EuMfu/WAroLVJtC/LAvpCeIxtnu3PWf3xD8WCGpywOZPqeRfjRDXVGwh0wSX57MPK4fEOIxpdQWzmE5ggIZXVWrnQTuqnsofObqNMhUKR4qvKXruD1wt7DKhWsu84lQdmerRiR2eK86kILxdFxZH2lnQoO5UL2XzqCko/t80/elKnM/Ls7lQrhccn0SWSx5aVoJ2DPCJ6M+V6i8+2O87U4v1gA9wUuHN/KiipFPg9DsKNFk7eW9Hx6r2IbYvw9l1CfFfQJnrCKoq7usgu/vwIFLUeTqNKUojEpyVEzQk5v25fKykc46CPlAiKYeKJBr4SlGzBL0lU/i4L3vVf0exP2zrC/eaKk3bP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 07:25, David Hildenbrand (Arm) wrote:
> On 12/22/26 12:53, Syh-Xiong wrote:
>> kernel_migrate_pages() has a time-of-check-to-time-of-use (TOCTOU)
>> race between its permission checks and the actual page migration.
>>
>> At check time, the function validates ptrace_may_access() and
>> security_task_movememory() against the target task's current
>> credentials, dumpable state and mm.  At use time, it calls
>> get_task_mm() and passes the resulting mm to do_migrate_pages().
>> These operations are not serialized against exec, which holds
>> task->signal->exec_update_lock while replacing task->mm and committing
>> new credentials.
>>
>> The target task can therefore execute a setuid (or file-capability)
>> binary in the window between the checks and get_task_mm().  The checks
>> observe the old unprivileged task, while do_migrate_pages() operates on
>> the new privileged address space.  This lets an unprivileged caller
>> migrate pages of a more privileged process, violating the access
>> control established by the checks.
>>
>> Close the TOCTOU window by taking exec_update_lock for reading around
>> the permission checks and get_task_mm(), matching find_mm_struct()
>> after commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race
>> between security checks and suid exec").  The mm reference returned by
>> get_task_mm() pins the checked address space, so the lock can be dropped
>> before do_migrate_pages().
>>
>> Fixes: 39743889aaf7 ("[PATCH] Swap Migration V5: sys_migrate_pages interface")
>> Signed-off-by: Syh-Xiong <1850029304@qq.com>
> 
> Hi,
> 
> please not that anything non-urgent will be ignored during the holiday season:
> 
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
> 

... and isn't this already fixed by:

https://lore.kernel.org/all/20261204-fixes_core_3-v2-23-9aad65727632@kernel.org/

-- 
Cheers,

David

