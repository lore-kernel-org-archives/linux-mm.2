Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6040E606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqnoQm0j
Received: by kanga.kvack.org (Postfix)
	id 81FFC6B00EF; Tue,  8 Dec 2026 15:30:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F7746B05CF; Tue,  8 Dec 2026 15:30:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 734206B05D0; Tue,  8 Dec 2026 15:30:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1BB5F6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:30:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C76F7401F9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:30:16 +0000 (UTC)
X-FDA: 85521958032.30.8489637
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 315701C0003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:30:15 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HqnoQm0j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of nathan@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=nathan@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796761815;
	b=50zpdvedjR5XGlEaM+sy2s+CyhZOf28+ZGVhMVfYZrXMD5r3Ri8QpIpHDiEf71sZRifMym
	xEAKVesvySCjnwHpdACaR1fVEFkk6tJ+8bx0kYXn0DEXvAnmzGFf5jRTTwzeWRhVgyrDpU
	iy5E6uCPl6RFGVwD6EM/2oEb+CdyY4c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q0xqjcQIBUYe8UmcDpYt9Ex087mqPov7vRC+vmXqJpo=;
	b=elUv0ulwWrbBdGPC7puIS1x2hpnshAJWgC/zQRSx1/bPDg/lQh37KiBBDjSO+jkok0JxoM
	yLqmH9S/KxNrdgMQfoG3sqkAQsut2ebz+SZWUrlidY6xzjOUteB9xED5r8xXZzdolJqcId
	vX3fBgNaZ8GDq6GCvqquzir2rUOWsJA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HqnoQm0j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of nathan@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=nathan@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4EE4543EC7;
	Tue,  8 Dec 2026 20:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE73F1F0092B;
	Tue,  8 Dec 2026 20:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761814;
	bh=Q0xqjcQIBUYe8UmcDpYt9Ex087mqPov7vRC+vmXqJpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HqnoQm0jfRH4GhMvjVChxowEyY0Pw8K6TB2orMdqKTCxuKswH9XhEY5Mk1XGK2CiJ
	 Nat9huC/36FiThLpUMCsicR0X2Xpxj4qMiKYNUAMPwYUmh2MbNVerrmJdMeRGNCevT
	 K23BjO8q2nlncPJKFSclzEO+RGYN389gQXM3znNYaXtrEswucO6elmORQJ7Tomb3x0
	 W8kJKxBL23UydMN6ZfGS2eaJBjefG1JcnV8pNtR3aw2Yd8vmdI+ZhewDfQAgiR7r4t
	 i6Gtowog7vrjjQDAat5rwK+oetQCzZI428OOsgCbfiukgiCOvfQabbtZCYp/cKUAf5
	 m98HvVfenBHLQ==
Date: Tue, 8 Dec 2026 13:30:07 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Vineet Gupta <vineet.gupta@linux.dev>, ast@kernel.org,
	andrii@kernel.org, daniel@iogearbox.net, bpf@vger.kernel.org,
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, linux-mm@kvack.org,
	akpm@linux-foundation.org, chris@chrisdown.name, acme@kernel.org,
	yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
	nsc@kernel.org, linux-kbuild@vger.kernel.org,
	ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
Message-ID: <20261208203007.GA3637786@ax162>
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
X-Rspamd-Queue-Id: 315701C0003
X-Stat-Signature: q7kh1i3znz3i7w4zcwei6j118xws36yw
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796761815-721088
X-HE-Meta: U2FsdGVkX1+L+arzvAh/4eYpm7uUlN5Wre4kxx0zWOl3xyUAWuzMrrpapY7sEe2lYw1FzC4ceAeF8U3gkGatQ6ZYz/rh/lqEt42C6lI0jJy8biy5V0u9b2Fq1a5UZZqPJUU2E7UDJsWzzMTpq3i9lhEIqgJSysSX02eqKYdZqVRqC1/mr8WZOogm8/1QPEpxusQn8052qmTcMalDCEyY9qTVjR36y0Nbb414lBAO/cxJDBz2sSvt3Q7I+NLCXebjB++RDnlHmgaGYE2JfYpa5Pijk4837iz4KrZSzsQFRBzePtmVsHmk36eBrC5D/zuvYlKVfCH5pBS0644kUOl5+4hYlbxIgBfr+uloRbN1T97F5mNxfyhAj5QdxXWbiIDRWqWttP+0e0emTLFaHLhSm1eJORhJokMxR79fcxEB7Ph1ujpRIYMzKGYqIYKGiOBbiDmH1sIlLQSERlmdZnhamGAtautkD7Xvt1S6eKUwmLIAdvcSywPP5+nvmhLuX83Y0xoZ45oBGEKFOGboMyxYdqhb1AOASeZvOxiSWB58bni2T6r6TmGZDy4lpHLBd8Yrvpkx16C/DPMlSh41tBP2i7gRSLUZq1LnS1eKauxZOaI02cXgVTa3oIzJoShBmKzwf6JauzyutAREmSNGS+CO82YAwVTNj49wvlJxTGmcjba3jgk+hBWj1Td1TJzR/0V/T+acd5lT9MfscTWigiTPV3ulevicRSS6yCsngwOsjt1AFwg3QnR4VWQna5fXxEUKUp5c4E9Lss/Q/CRZtB4/NNm8StB4J4V5JCoTIzMOqcqi/LoN+J82kfU9Fh5qplOEv6+632WsRodfHfDwp5Bw4ZAO+wx4kmcp7RwQHv+4/xH8ZyVpKPhgxx1u8ldYYWlwUa6Sli3UMyDwwlTQxA18mGL89PIfALnk/2Oxvuc4p2nBoqqMJtfxB2EKqX91C5rewOD38bLXP75w+CkzMt2
 ds9RhaeA
 nv0NDkfuio51aCLzKj0wKcVJ64nJgd6CkzhxtX5dCuUjiUHUkWZihuWl2uz0PD7E1UeKx9wU2+7bsj7VT3VfpkbTNvoVMfxBZZvw+9P7GPRBL4n2e3D4U+p4+EbsoYmymf0mwtebSqV/tiw2JirsQOGedVTbQL/xSyoMUoHLifW+3w9Jwx7xz8gZ1/qMDAB8XK0y+hd63Q0eaQJ8ZkB94GQ3dQQ8Hg9RkFK1WwfLVVJOQNflji/QPcxW4aLqMKMpfY9LK6AbAcfBzuQ7hY32Sy1JRx3j9M5xsR3s7FzJ+0NKCOwUZVVepX3AKmEktHbuj8rqbY+r2A/cHB5Bgu2YYs8TInQjEPHeabScKMc859IC0AWcCvsqJh/I6TEesiRtVKl44Qc+1wnhVjwuZ6CyYOFsuagD2eZCqKfJfXLdc8s0QgoQjKUaHavM5QLqySV0TC6Z5nwnXcsE7asCyTMe4OJpQQoWBHHPbCkEpEFQgvwalogcZP2uLzbwJvJc1pG63yJXhlVmh/1LKblNe6s01+g+rzfKm8ZKMO5kWDteQrzIRXIvh/JvDg/NdvLxDJW765tTFeO2kJwwQdhj0F+dXJk82f0U9IbLIUoKlyTHTGVasDOyCJHjx9PA9+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:25:56AM +0000, Alexei Starovoitov wrote:
> On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
> >
> >  include/linux/compiler_types.h | 8 ++++++++
> >  include/linux/percpu-defs.h    | 2 +-
> >  2 files changed, 9 insertions(+), 1 deletion(-)
> 
> Nathan,
> 
> this is a prep for GCC build, so kinda in your domain.
> pls ack so we can take it via bpf-next.

Sure, this seems reasonable.

Acked-by: Nathan Chancellor <nathan@kernel.org>

-- 
Cheers,
Nathan

