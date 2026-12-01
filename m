Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7BEB606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Urh3CxeK
Received: by kanga.kvack.org (Postfix)
	id D2B0E6B0667; Tue,  1 Dec 2026 13:05:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDB856B066A; Tue,  1 Dec 2026 13:05:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF1B26B066B; Tue,  1 Dec 2026 13:05:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A59696B0667
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:05:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E369A80F8E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:05:27 +0000 (UTC)
X-FDA: 85496191494.18.760BA63
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 200B4100015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:05:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Urh3CxeK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148326;
	b=6qUwCoj59xnH1XxAaUvTH2ABcur7zSrXaEC0o/e5ZGbsSZHGwXBHk4AXeoteZbJhtcnDeI
	k1gBeEggW6iSjKKP5J+JJWhLSzSQi5i24hmAQ5mKB7yveILH3p6roCzczh54AOl7aHwcdk
	6cLCTdHNGCy8BywieUsfTKId6GICy0o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=95WciFYBkN1dzlQSIRTm5FYWzZZUX5tPGncKNNxxMHQ=;
	b=GlJizL7b/Ch/w+EnqEd3SeSMI+97GMhGSZMy2o0DFqmiWBhOdoyqmxAKYEtd/6pUYYSVl7
	E0Mal73X6JC+Gq/nLUhKr6GiSHqor53TvgGykzTgkXMbS1E9WXUClJ2A5OGPS+45vXP//V
	ULw/6Bd2YGYOSKGEsRYKwdNpbe9bk/c=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Urh3CxeK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 501EE4226F;
	Tue,  1 Dec 2026 18:05:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27FF1F00898;
	Tue,  1 Dec 2026 18:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148324;
	bh=95WciFYBkN1dzlQSIRTm5FYWzZZUX5tPGncKNNxxMHQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Urh3CxeK8iefhOaj8bASpyoCP43WmnAexd9dAdpv3QtrbYnc6xLzXl7IjnK0knVjd
	 wdmiFtSOVLsEcfLnk+P8y4MmgPXSK8ZXqi2MtTkvzP+UV8QrUcLWio/nGBiVGxEMgK
	 DBG/yNiwMTadp5VSzjxZBhpfPCUKFskXpZ/MIT/ZSYugd5mmyYsJuSlnkMXbld7P7e
	 PFmpvFGBMpznQun9K3nDcpnx/D4/292M8cs5AqltLofpdECo0Ur6IzuyZHoU0BQ4fZ
	 voJeYyKCpp6z4NWxxunrlwGRWa3doLZEgTq8ZwmPaTf3zWXVdI6vHoy5l7FlKGjMgw
	 HYYEfCdCVTASw==
Message-ID: <5961f1ee-78c7-4780-bb1e-5cefc067f39a@kernel.org>
Date: Tue, 1 Dec 2026 19:05:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] mm/slab: clear stale layout values in
 calculate_sizes()
Content-Language: en-US
To: Harry Yoo <harry@kernel.org>, sashiko-reviews@lists.linux.dev
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org,
 Chris Mason <mason@kernel.org>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-4-cf13b6be6692@kernel.org>
 <sashiko-outbox-238287@kernel.org> <aw2VqU98l6TQoQIC@thinkstation>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <aw2VqU98l6TQoQIC@thinkstation>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 200B4100015
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: jibgpkh763fb6pdh86d9scsmn5e689hp
X-HE-Tag: 1796148325-296803
X-HE-Meta: U2FsdGVkX19q5lk1iMDNbIajJW53iz8QlyDPDzkYvJEELzWA8dgaCPrTn1OWHmEhZaQTYB0AnKKaoSBSyp6AzSK8q5vWpwnRNFLxB6ByLw3kHXwNm8wbx8v7tsCX2ydTVsgW+iplglZ1VQJAYQqO03H2ee04bacg2FWj06InPEiZrQi40Liyom+Ks5BeEZQ7huFan3zDlSrEpWrMPF7JH/d4x1g9UyvOznCRclDrd2/aGIOwjiNHFWX0I2eGXiwCRtXVpIpkkIJR+wFxKS2oQOJtw8CfWX3INZ3zyM/bNqTbURXnFIowQIxjLCIlx7HQNBGQ7561PB4hzcf7BUyCCNy1uhRvXtMI18xGphuc6y4NjddynBeFbzJkswmW6p22VFSC8z6oNDWaHxBDKBSCO8ArW28/oFSMrpiGuqsSawRtN6O3n2+IsLb0MtxLkq/m6yIHK2qpWNSrkExUQU3F+Enf/NbwiXQX/bpdUb03FerXrzFk5geV2XzsDGmZFmjMTvB7+0cokivdUgEsL1VFgmgsrfDnvaQSvq/6RuZB3s5hMNpUK+AEVHZp3qW6+oK9U+S8cnf08rJpNCQC4NMdDFzePeC6kT8n8GwXbYY40S2OMlL2+rODsXWV6Jn1RKXV/LoRb6sUZR3JLiqfwu0M/qvOn/njk6ixfeYKV1dBHRT1cL/Udbqrs1MrpNVzs4YuNyo7fLWu/OE4zuJ1tl64CgxZZaNY2EyFJ4eC5FmWdrzZUJBhVvm6/uUX8vB8FOgZVjH08cZlOYoiBpFV1S3CLP19Z7a04/PGmRXJcRDgM9g9wZaZSyiHi09t9Jrd5r0ZElr/wNOgKopKjc00bY0qEH5pD5Xx0K6Whjg2IRYC6JmMsZ8CbaYvCQGdcZqlQetBUOAz6W8dm/jGMPxTBtUSuLYxHxhhvj5TjLEv4SstlUTtFQVYA/b0NOtVDaYIhf+OSRFd34JTwFXnYfNeWDj
 C+a6zgtq
 fmjWcJ+KLAQd8mF86iqiMelsXJ6JVMdp0WCGMyMNa88ltMk7q6KXz5/qMp4LuP069iHMqDgXkt6cFp6LmEhBBOA9YD5hK2SHf6Wx1FDPYV265nzDgY+bghza3UsEXT4csGXwqACN/N4oI3DyXDlrhuslzVdp7P85WloQiYzoqEjAmnRaVk8REurPXOWnozroIil/t3xXAU2kapah6HzqYPMC/i0Yxo64ZxPAHMG9JwBDOIffYHAaTvKKsTwMzb0FY+Zt2+uZT0SJTkPAN8RMFG0Zl+1mKole7atXhAY70cw83AKvP+1Hx5VHfUsvso0Bw7lXs6SW1oNwRk7swtea2qyvKEVODyWUL2icAYfae91hUArvSmGVRtzlQWVSZZJGVsJ8uVcvjikg7syne1ciZhh6MfKcEaXR1iQf6gklUPSFy+Zzvf0EtpOq+PnwWx+b4I0J0iC8Rfq9ndQMmbT4MPGEWAPcl8iJhqaiIDt6yHag7+znYuXzLJV/oowm5aVZ4XWcYtTvrVSFGwHxsSFUJwDYlqRiZQg8NfX0/LlLkUCCUo2s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 16:31, Harry Yoo wrote:
> On Fri, Nov 27, 2026 at 09:16:00PM +0000, sashiko-bot@kernel.org wrote:
>> 
>> [Severity: Low]
>> Should SLAB_NO_MERGE be set on s->flags before the second calculate_sizes()
>> call rather than after it?
>> 
>> calculate_sizes() only sets SLAB_OBJ_EXT_IN_OBJ when the cache is
>> unmergeable:
>> 
>> mm/slub.c:calculate_sizes() {
>>     ...
>> 	if (slab_args_unmergeable(args, s->flags) &&
>> 			(aligned_size - size >= cache_obj_ext_size(s)))
>> 		s->flags |= SLAB_OBJ_EXT_IN_OBJ;
>>     ...
>> }
>> 
>> For a cache that was only unmergeable because of DEBUG_METADATA_FLAGS,
>> clearing DEBUG_METADATA_FLAGS and SLAB_OBJ_EXT_IN_OBJ before setting
>> SLAB_NO_MERGE makes slab_args_unmergeable(args, s->flags) return false
>> during the second calculate_sizes() call.  Even when the non-debug object
>> layout still has enough alignment padding, SLAB_OBJ_EXT_IN_OBJ is not
>> re-enabled and slab allocations fall back to separate slabobj_ext arrays.
> 
> True but I don't really care TBH :)
> It's fine either way (to me).

It will be cleaner to do as suggested, and I'm gonna respin anyway. Thanks!



