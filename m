Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20BC7606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNPmPq1N
Received: by kanga.kvack.org (Postfix)
	id C4DF16B0600; Fri, 11 Dec 2026 14:48:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD5746B0603; Fri, 11 Dec 2026 14:48:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEC366B0604; Fri, 11 Dec 2026 14:48:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 87B2F6B0600
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:48:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1182D80AF2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:48:15 +0000 (UTC)
X-FDA: 85532738550.14.8ACD306
Received: from mta1.migadu.com (out-48.mta1.migadu.com [95.215.58.48])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9449140015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:48:12 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GNPmPq1N;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of vineet.gupta@linux.dev designates 95.215.58.48 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018493;
	b=mY8LOFsVALC7iiab6Pq+SYjRlHD7J0ckSUf7aN1oERtGkhJlH/SlLoL4Acw7rGB3P+dWH2
	C9WQoBapjWNOPLzWdUCusyY3ILovH5+tWODPu1dJl/CSM+XcYDZB3Ed5BekFvo2sbgkTct
	XPUJmieY4AHeSRrNeCIyzB9RIVa8fHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rnxvhLawh5B3QeRMSeq5ZH8gQluvAAVZVsX4SrygfF8=;
	b=qUBFX/pLUlOYa5St4DwHVWVT1uOERexy5gPT2+lOS4NOsnjnvbr7ZyOa7/ffLqKShwVUCq
	dP7SJvy8Qr3PnNvwYoAh51WCJaYYV7D3v8hlUszisYKnSCxL/R9Y0XCp34acjqjJ3Fzrdq
	0u/3CL5qAHLOuQW8Vo6ylnXOgo0qd/U=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GNPmPq1N;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of vineet.gupta@linux.dev designates 95.215.58.48 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eF5Lb4ZZ7AJZmNUaFXea5BN1TyarxKaoTLFguqCdW/c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797018489; v=1; x=1797623289;
 b=GNPmPq1Na51q0qCGMbVfMiDblSze9WUeOhnG6pDYP9DBb021/tEryHsU9ApGd46YLk+ZlxDz
 LfSJnu5GJrpFQc2fw1N2NwXKZjJ8EIJ+1wQuapm2t+4RGXL+VUpPBUnSBuhGtcUQWNJj4TzzNC6
 AS9CDjC+TGs04+X+t6Qr+JB4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 91a81971bcc298af;
	Fri, 11 Dec 2026 19:48:08 +0000
X-Mizu-Trace-ID: 91a81971bcc298af
X-Migadu-Flow: FLOW_OUT
Message-ID: <54fd4a21-529e-4713-9f71-bc39a84b6a79@linux.dev>
Date: Fri, 11 Dec 2026 11:48:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
To: Nathan Chancellor <nathan@kernel.org>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 bpf@vger.kernel.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name,
 acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
 martin.lau@linux.dev, nsc@kernel.org, linux-kbuild@vger.kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <DNF2EAZH47YZ.COJV5I8150K5@gmail.com> <20261208203007.GA3637786@ax162>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <20261208203007.GA3637786@ax162>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: nua993za74eeup9obrgde8nsy6jazgp6
X-Rspamd-Queue-Id: 9449140015
X-HE-Tag: 1797018492-417450
X-HE-Meta: U2FsdGVkX1+Kk8gwzUV0W/WMG49B0dVYZuedmfT4fOkaPnBw5gCOlWMZvScfdo9lwBDFMOp1uiBnLHsA2w2hH29OVmFziIfQklMjdSMSpP5aKxwGHtDAfM81CKSw3ujMx0UphuTHOLkPI/kDuN6NOepdyUfdOMRCpz5PEI4vjZ/EWA2z8p4lSVU8+RaEhfrMSR5qqq/hs7MPfu2IHZe6bs/jgpfxHIgvvwfh6Dc3JBQLQR6WnWnDYfP1WMIBTkCzPCfEGGD6+mW7Epw8zI5to+wTO8iwbjSOWVWrcEJ6tSPNS1Rq6y/wIEdecpArJMXuT2zQg8mwiCap3bFGZUjcA7jemLqgjwuUjTbjChRru8xPf/qzOfhFR3C4T78l6tepCvAIyAItIiZ3e+TlY0f58nfGHP9e9TmOyBMkI3TIiaIN5mWHQU0xtQ7lauJcv5oym8QG1DymFfmf8pJ3xgQU/9+/3EvxPEOI7keMUMVMJnw8QNrEKbwaPcx+LvoC7zjgKNm+AcWzWQ2cAOjHYTH8AhM3TxYH8x2vW6FGva1zu0coYZwCo4u1y2cx8XDqD3Ckerv4qagDjKwwVGWMHfNxln1h/at0rybIhqKn71xx9sCV57Ogun/Zp9IBDfFUHIwJLrjGbSTPZgdbmAPb5aNXFZ8wXoQ5lQn8XGdGSziI6nWx8y9iAkZ73xVyWiHZGVKVjbRQajgos32IItO4X6p1SVsLU7m+CY+MVnEBWdXgNqXWMybSrLuyp1uwwR5KSP1UWP8G/b+RyPr2BZx9/c5nOXawi0ey+Kvt3E6kxlN25FFwvsPswJGwMRoNCOikJd4BQ10sK8xa6ydn1WoJ3rXNX61AiVOrn/EVyeQa6SwLQefcABWKRd2OziWgPBgT4QahKmDxLdv4qyYgwiS53eEjvx9FqqoMpl58/FFmQtW9nvQQiKuvtUJXx74hvWQOXaq06C2e1pd/uSK2jO/V99Y
 QCUjRjt2
 2XISZrZfPWevmmviDmRyx//RrcuKO6KgxmZALxRLmfhv7nlhkqRELHvxg5AjxKB83IYaKBaYkdhU2mHIKhugrCMwzGTFy4iRYGToWGDgtMuJnpkezQRTKeEvI0mLkjOzHNDXePDbp3HlNxYybHlmgyqB9YoJpKACPo9mdHmBJ7VQmDBOFLzgRkHA3AmJWyCDS866aN2QF9f8ENEraLte99trtT4JghKi3WTbX/p8u58j5U5j2waaoqPU7n6cIgasLCnsqJIh7blIso+hYVy8VjXfFx9ijgdICwloafO0y18TanQygE+S3+JVMP5C5sTMkgmZnmZq6C1GDzRgmUpgRPivZi7Y1woTvfQIuK57kZ/kOQsrzTgJyPNZwiA06ufJhH1EoGvHuRT2PAxJMeWK4xr37p9F8KH0wfMOzp2ucZ2DJnyudZ6M0hxNnpaQGHDx0bO3uSno2j2omA0eAE9HI9i77oh/oq+C94QiK2tjhfLjzO8AnGgk4kJp1xzGjPq3iqwG7FwccHqdHHVy5+cVCFDND1d2Aufu4U00OcosFl8rwOFT0qWLStdyKen5KWRI5mr8kMV923P9tTBNacWCkSzicaTe35F7voHk9iNtz0fxOEAnywsfa14uLnUToEbfKcmjF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 12:30 PM, Nathan Chancellor wrote:
> On Tue, Dec 08, 2026 at 04:25:56AM +0000, Alexei Starovoitov wrote:
>> On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>>>   include/linux/compiler_types.h | 8 ++++++++
>>>   include/linux/percpu-defs.h    | 2 +-
>>>   2 files changed, 9 insertions(+), 1 deletion(-)
>> Nathan,
>>
>> this is a prep for GCC build, so kinda in your domain.
>> pls ack so we can take it via bpf-next.
> Sure, this seems reasonable.
>
> Acked-by: Nathan Chancellor <nathan@kernel.org>

Alexei, gentle ping in case this slipped thru the cracks.

Thx,
-Vineet

