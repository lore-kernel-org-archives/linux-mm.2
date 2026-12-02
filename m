Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83998606A331
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs
Received: by kanga.kvack.org (Postfix)
	id 96C506B0625; Wed,  2 Dec 2026 05:27:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D0216B062A; Wed,  2 Dec 2026 05:27:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 748576B0666; Wed,  2 Dec 2026 05:27:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 402756B0625
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:27:08 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9A6DDC0234
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:27:07 +0000 (UTC)
X-FDA: 85498665294.16.393BE46
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7B7254000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:27:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=r16GG6qs;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=r16GG6qs;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of clopez@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=clopez@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796207225;
	b=YgS0uUWOr9w1QatTkoaopSLFmui7SMBHRbjpgra4P1nSkNcY4mnyCDfs4QFxh0mE5c09Su
	rCnk4+3vPvTeYoRdOa3JglI5G2aXUed1dkaRiIVCvxA/h87frn20UgJgknVzzfIShrnp8F
	0a8kba/2tcIxX7t64aY8VJehRa6UuGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796207225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=ML1kef4pwJxuhV0XFYtdu8sNok3k4FH9YjkqoJg55DHaQ2OsOLqTYDi/HMxMFvv19YLHQE
	7Q/2cUwlLKib6X1weNbFma1VLmpGCzV4ZHfPU0H0wQWQ8zICw4YaJHnuoxi1d9EtTY0giU
	wmTY2ShJnYdak0nCAry5oXm0UqnOXLA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=r16GG6qs;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=r16GG6qs;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of clopez@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=clopez@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E26AF221D7;
	Wed,  2 Dec 2026 10:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796207223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=Hs8VRmwWhYBr7XBFAyaHcLhSIpuWkoP/2dD1y+YC6qJIfmJefbwCNZEYnMfpet5TJxHWdF
	FmJHETGVe/vSrsviKXR4RKqhGAbLAHJqxsfX4Jrv3QkAY3nXYTqKVUY0BIexsVWm2Q418C
	zuf9zOf73Lm0AEHTs3S0AGtPo4hxjNg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796207223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=r16GG6qsBgxc6+12B1liN7uUxwi5y3YtpGV+/5PbMN7YqItGVakvUekPqbTueEI+/v9oem
	PXFJUONRNc+C8qBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796207223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=Hs8VRmwWhYBr7XBFAyaHcLhSIpuWkoP/2dD1y+YC6qJIfmJefbwCNZEYnMfpet5TJxHWdF
	FmJHETGVe/vSrsviKXR4RKqhGAbLAHJqxsfX4Jrv3QkAY3nXYTqKVUY0BIexsVWm2Q418C
	zuf9zOf73Lm0AEHTs3S0AGtPo4hxjNg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796207223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=r16GG6qsBgxc6+12B1liN7uUxwi5y3YtpGV+/5PbMN7YqItGVakvUekPqbTueEI+/v9oem
	PXFJUONRNc+C8qBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AC64F13505;
	Wed,  2 Dec 2026 10:27:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hsX1HXbyD2vjZwAAD6G6ig
	(envelope-from <clopez@suse.de>); Wed, 02 Dec 2026 10:27:02 +0000
Message-ID: <43d74d02-3363-4c50-b567-6cdbaef15314@suse.de>
Date: Wed, 2 Dec 2026 11:26:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/9] mm/mprotect: add MM_CP_PERM_UPGRADE
To: "David Hildenbrand (Arm)" <david@kernel.org>, kvm@vger.kernel.org,
 linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-riscv@lists.infradead.org, seanjc@google.com, pbonzini@redhat.com,
 akpm@linux-foundation.org, peterx@redhat.com, ljs@kernel.org,
 imbrenda@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>
References: <20261112142039.907090-2-clopez@suse.de>
 <20261112142039.907090-7-clopez@suse.de>
 <3314e44d-dbfe-45da-a1b0-8337784a5e86@kernel.org>
 <5412ba3a-ff32-48e8-b5a1-d46b97cf5f8f@suse.de>
 <4b60cf7b-bf8f-42dc-979e-71fe6d00c5d1@kernel.org>
From: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>
Content-Language: en-US
In-Reply-To: <4b60cf7b-bf8f-42dc-979e-71fe6d00c5d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spam-Level: 
X-Stat-Signature: be1nexakwoysjufyaexdiqjj9pkgmdju
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 7B7254000A
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796207225-83660
X-HE-Meta: U2FsdGVkX18xTXOwC0+BmHhMhLSdD+F/XfJwkfWgghs9l7qfHNzyZEf+7yDSObNK+P9PMeyKNky4ihzhpw46hLbI74whOHn5tH/I3DEnSeVGv13/9dTmyteIqCFLlGyOo3g7vVbfmxOWfoLdkvgJstZjcFdDKvxbnXG61u0RRqAYb+LZU1cw+X4Iwk4J8rpGe+f3pyE69gHfSLZlPN4bOs7rzRcj7WZHFg4+jrFCS2U0gHUjoSto2QnRnFyUysrX8fHa6O10n/6NdbtggHrkdWIFycSEVjfxiG4Pbh2GnBVf+8MQc/o0/RvmqP09hIR9vasmPHfu8XLsyLec0O3wM7SCPc8kQQuHExG23b1B39xZht98xo5kBiKiCDb9+VkfP4t1r7fa+UkHmYFsrqvecRy0F6PWTyQ2DE8aMQiL36VSkZhL8lOvB6IRu53SmOeLO9YBFKDXPMAeXyBXl7k6q+hb7LtY6fE6p5R3LobMoFKoXD6PqxkDBYmj4+OfexQ9B7ISzWAsmZjed7+dRq6J+ZtVSsXecUsdxmLYhKy3RsfjBoNzwQLvlynQn2dPF9Eysp6Q35r6m6TXsq9kj35fdUJo/omn7d4gkJBn+QATrTuy5OAabNMji1eK9tUuWS34Slwy9+ve6SvirLVnYeJ6mm+ljouAeG1M5ejv66kSpEPlaIGXym5XgglnojEZIBUTC2C5w9GGG88k2DWppFGj4VcVaC4gfpDWgwNX1lBC/vvhVsEN4WUrSiePbUM7K+PHdaxwq2zeJ9UZ1FrDrQJj68yV+xGi1kEfgjxtGPh+jtinY+kaGAgWdCWqnZlSAwTrISes+rAC+V2qdW0AeEHmSZo8Sr84eDRE1gayKAxAXB32+RsBnK0JUsKs0pTstXMAMRAD5XIRToKAEWKUfCivmveCmLtgAvKYlGEpqyN9/XTnfQLgDy3U7HyN3HnZeFZRUmhTHXJzIYC3WOolI+d
 Fl3v5glN
 gHVJsZJjeNIboDj/Mo6EIrQ095+1gI5Rfxff8ZXEZ22ZKB/tpJzKKfhy2F7ISCLx4JPDNiIB9TqI2tWlQWbwHk9yLGxPUfM44SOZ0g0CUToi8u2Oev/d99/YplPVhWioEt3Foyk1iXM/40yGfDMGAbwb+wIsYgzVezJO7PL8gO8nfQDpxgLsT7IndgeEnMfTY9QeReaJhjPcPjdRM4LWwpUt9DPh8FvSqV2oOaQL1/LNbrHEbo4pjOD2aS9K+XzEdJf0kPW0uc8PKqEF5kgg+YP/5n2BvdeIa+vM9hcDp7hV25WUfiUZSlUJQczovoLeVtcHOKJ4+UNZdlA0EVnTeZKfZkG19xk2nbjKWhqNUZJSbCzNoW3GR5Q3EluWetNng8XuxJEeoJ87QnCMEbR48L9zY3yJomAdBq4VRjO3hV9icXzmChuFUhhl6IYwN1jNjhGRGvm9/nyUOttQ039LA0Fv6di85u5iu01ydlcK/G8M6e5vrEc8X3omfIc9wmBCLFZk7YcBh2witOtGvYeb8I5vOHFk5Be8BaD0RtbDrqQelRiWfHkQq80xj/q2SJJgeWZG2QjI3BcmKqj9ILSY2oyQELQLcJk2ZU7WPhH3LT90iatnM64sl2JY/wqqsCBzV1gsJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 3:12 PM, David Hildenbrand (Arm) wrote:
> On 11/15/26 23:03, Carlos López wrote:
>> On 11/13/26 7:51 PM, David Hildenbrand (Arm) wrote:
>>>> diff --git a/mm/mprotect.c b/mm/mprotect.c
>>>> index 84bcfe0281d3..8c0fcd10f5a3 100644
>>>> --- a/mm/mprotect.c
>>>> +++ b/mm/mprotect.c
>>>> @@ -767,6 +767,17 @@ static const struct mm_walk_ops prot_none_walk_ops = {
>>>>  	.walk_lock		= PGWALK_WRLOCK,
>>>>  };
>>>>  
>>>> +static bool vma_flags_is_perm_upgrade(vma_flags_t old_vma_flags,
>>>> +				      vma_flags_t new_vma_flags)
>>>
>>> Two tab indent.
>>
>> Will fix
>>
>>>> +{
>>>> +	vm_flags_t old = vma_flags_to_legacy(old_vma_flags);
>>>> +	vm_flags_t new = vma_flags_to_legacy(new_vma_flags);
>>>> +	/* VM_ACCOUNT does not affect page tables */
>>>> +	vm_flags_t mask = VM_READ | VM_WRITE | VM_EXEC | VM_ACCOUNT;
>>>
>>> Why is VM_ACCOUNT a permission upgrade? At best it's "no change".
>>>
>>> What am I missing?
>>
>> It isn't, this just means to cover the case where mprotect(PROT_READ |
>> PROT_WRITE) on a private read-only VMA sets VM_ACCOUNT as well. Without
>> this, the change is not detected as an upgrade.
> 
> Why is setting VM_ACCOUNT and upgrade for permissions?!

The mask contains the bits that may be added on a protection change that
is an upgrade. PROT_READ -> PROT_READ | PROT_WRITE | VM_ACCOUNT is an
upgrade, so VM_ACCOUNT needs to be in the mask to be detected as such.

> I'm sorry but this is all way to shaky and confusing.
> 
> Take a step back and think how to do all of this cleanly without making this
> code here unmaintainable :)
> 


