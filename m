Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06432606A327
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIKaF8CI
Received: by kanga.kvack.org (Postfix)
	id 25EE76B05B3; Wed, 16 Dec 2026 12:34:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E8776B05BA; Wed, 16 Dec 2026 12:34:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D7166B05BB; Wed, 16 Dec 2026 12:34:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D6A566B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:34:09 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F2257A0B2C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:34:08 +0000 (UTC)
X-FDA: 85550544576.06.DDAB28F
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf14.hostedemail.com (Postfix) with ESMTP id 01DF110001A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:34:06 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nIKaF8CI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797442447;
	b=X6VDSPyV4+LSxl4WDp0VTb/qba8HxU1ZzbQW7JIE2+h5UW3c/KxkO2JJs7wiJAPTCSZ5lt
	B4vWHuvJIXUIJ3tTWezbNvpBXg5vW+6o+O7Q9LWrEMYJLU4+4csgvFHO/+qL9McXB3E4Z0
	SSK7DemMHBVBjXrcEl0eXkkf4eWCvH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797442447;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
	b=OyEK02HvupZwUYjWVV82QePUTsndSJwYfqtMtnx3iQq8N0LT74Rb4+w25+UalG4BFoKxZL
	EVSxb8abvL2XCBBaqQtz5BZviEc45BPioC3mMF1mHHPnyRVwfWNb+3LwYwSK586lMQ8MKN
	lvzr6yOGFBEaClDd+eznvP0h1TH0llo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nIKaF8CI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso21733645e9.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442445; x=1798047245; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
        b=nIKaF8CIyybRcpiBsNRUyaqPsV5JcMl/3ApdOnAUzn12C6RIRCcUAPpeFcNg23IQc2
         EOrCMt/CR+RqNau8b427tkdbuYl52iTeYrNYajbLI8NHjwsD3waWm+m2pkLSWNNZe/G9
         tNfjxN+dXu2VsK/3n/RQ6EXnzpj048IGA8M361FRmHxlQxm28qQ7G2Ap5Gp4sAnIVXS4
         wupDJkltIgAPyyRID1FfX66iCziaUyG+ODcy33RtG3dWNSsNwUZppndPDc1fA7CeV3TF
         YadQa2LAZLiVri9HTK6xcHE45dD7tThiZTZaK8i9PdtbsI0jdvWWkf2fnLcrlM1uda4P
         SH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442445; x=1798047245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
        b=A9y45pfnZK4LaYCv7RDQSXS/s0zLOUCv9IxoLlO0+HilqEfvAq9WzWSVz87lmna2Ib
         5lQQBR5HPnuGeDMRnqq8iwimul+x6lLqH1UKld3KyvC4VNStvh34BjLwGQOIfC6oIf87
         4DzmRnzBPWrFwwmaakPPRXIdGOEqs8THi+pyB/nQHUZFu1pS5azpDMlWb3wB/CRiqYfV
         gr39lez59AfCe3rM2N26ldCk4uF1V/p0Y1FBKnkDzBRPaUJ+cb3NLYHuo/hqmYfaB4vW
         iBMlv7Tjb09Cuhr/vJIDCal5PMdcuOKrTV2dAx06cQsNh/tltiCdFStUDd9KIaIUqeBj
         9PNw==
X-Forwarded-Encrypted: i=1; AL+hErHO0+VSMChQ5q4Dihqt6enMQAGajOca7ixZlLHocW+fYGVYJJWcMZgR8HYNusIVwpWw1Q7P5x9hSw==@kvack.org
X-Gm-Message-State: AB4q+uEsnGKJQZoj6VA8iAsjA/kDES4ZTnyl2mgWP7H7Wz4fQxEh95C4
	w6UDYb46WsOp+H5MLk/S3SicJOe9e68B0KI/PdoaSJ63bqdPcIR/QoP6
X-Gm-Gg: AZFdTZcWQjlxmi4saQZJLikmWc+M4w1xOX+oMhG4q4k4qki3DZFGIhlAKt1+RbnmtpV
	KFW16K57WM3rLWzaxYGDotNk3710awcuhDbL4vbFoGFEmvQac968zQMCf+mmRQ7i/XCJYrW6Cm+
	TplrDjYKdzTFSOCu7XFWhLjnoK4pJZiCdmHDsxMXtY7jchr5L3kf48jMN4Bp5s+DlBimYqu3wke
	FS025YxCJUchFYNKAYzl2R/xmiGorScxElLyc6ZFXVLntT4yt/BptTZ9Otnw2d1W/cb3L9lCaQj
	0+uZjXro6FjVH55MEa8CNxGdALtCcrqcSlTTar/10uk9BhYb1DaY+vAy/JWIEpQYlw/EcGPC0tP
	8h8gcK3tw4FVyaWM4q4qiEo/DKdokPO/RXKAfc9OmopJfp8Ll7mNjLLLGK4Zs2cBN1aJ0lNukRQ
	ypGHLqS1M92UkMi8i4u701UrFG/Fi25XwdFzJaVmim5PMN09h1RLJjCtl/9ppdryjp52I47Nx02
	6inPMIw4o6bt1y+9/VdZz6+GyQlVmQyoIoZUgTjzNYp9PUaZHl7QDukHpEKO4YrCLE7xVIOnvNw
	4fh8mf/3YPoKeaZMxOLh9N0w1hcfqnY+HhtE+VurOzmC8GxIqpCumID03wwu1CxC2KDd64ecvSj
	wp9eE+/qbbtc=
X-Received: by 2002:a05:600c:4f86:b0:4bd:812a:57e with SMTP id 5b1f17b1804b1-4bd92d24735mr66507125e9.22.1797442445394;
        Wed, 16 Dec 2026 09:34:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm7063471f8f.17.2026.12.16.09.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
Date: Wed, 16 Dec 2026 17:34:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
 linux-mm@kvack.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261216173403.51a48f29@pumpkin>
In-Reply-To: <ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<20261210160557.3ffb5001@pumpkin>
	<ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: siieh7nrixf9k5rmcnm1btzd7cezundy
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 01DF110001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797442446-519064
X-HE-Meta: U2FsdGVkX19g/P6VdzWkizYGWbfhZFCYGV7Ez28vdYTTVh5dvXQXH8wDkmr1BjkYb1D3KX6u9crXgrV3fXAU9JvxH/ZB5ZzJm3r9wrxLCmMMg7esBmdBCEHbTa62Y31IelT3k052iofa7w4U34kYO9yZcAANNNiuPiHyL1cRhlUl7h/aN5mQoT4aiqwxXLnQYYzHxPznCJAWrFytD965ROUv05lcZhKdKRuIPy43RfzGOV2BSyaz3OE3JP8gome+rL3dQ32bRHf9gywQxSTecmlwd5ZAgxqir8rKZMAJkKF9qii2aRW9ljdydNSrnBXKtwCfF6wRkgBB3FoQsVlMrzMVW2rQOGPj9775ir8g0k0bhpK7+EgJ23OsFK7pQONUpN7qa82khOFqsw3AzDdSKA7dWELLb23VA3NO1ky4MG60cZLtMgZE0WubHmLTX8+QnUKg56Z0v8gqnezahVe0z1Xhi2cPp3HClLOd5n/WEEtEQ/jyiaeZqzdy/e/SyV/AXdDJcUtUeSfDyLIFh4rnCsIj9yMf8/39WqAyrDzh7KgDUPPPUWf1AptLFMHySrHMdGfhbL/bJ+tCFNaZKWWHcYoqq3MwXwskEVSQRAka96NunKTyxM45SgSL84oNEudw6vKZvTOQPUvh19mxpF7U6xQokdawkZBoS9nYeqmPCgRUKf3z0q7Mg8A8+oMOQbJNPUbjuvYWVYNKCImUHSb+p2PTCNTOdym0CWQkPtSvFps03diyKLqj2BzKAVYpyMLNkzndaj1jUadYtLvW0TL3yZ23h8DCPggpdIfnBXr5Xh4TIm0dnxbfvCBNRE6Aq4SS7OL5yHVDdxpN3ylP8llhq7fbmPLRJI8ZF9cmpxhoX5XctX8ourWnIf50tsJGOY5RXYURj7v2BnrgFggt6v/ZH6aks9tpsoXc+SRh5Q5YF4L0lzIjA2YOW2PrljF5R8RsEPHj1AF5aoD7jXSfn7G
 6yCbr36p
 YiF+da/qi8apzpLTbx5KVPrfs2UZmfsqD0tbFBwGcOGCwCQfBrI0Q3mzyu7/5CNL7O3oAiSTY8klAs9tCZyucvTFo2lU6sk6UBTjbwcXWLJawOVVdwf1k01fsE2WFh9QIXojhhTamHsn9ZtXzL9LWvV13cNRfrXz3TDKG02KEd6UN3EYOuQ/KS+CG66mv3i8UbW82v4PPFDi2x1yccXIL0ALksbUYtVsIJF/Bf0GWkzn1a4OIFkWBYnK3nrx+/vsnHRHmrFnLxJma9dJKHN/QOoB2+HrNTsnAbWSjh/XJY0yrP8jle/pM3GZ9r7hFPMJBs+DPmfCee+KCy/1SMk6MnysQk4aOUEQBCj6fzB2gwRkcIXswfe94ouAfqrSlTp4QJRYjeQzj2rkZXea+n7NvOuVfUHbxoLmkg9FHNbM86MbeCZgVEHGkfkDU2AOUU7MrYdXCQkqhkmmfYDzItgwN6Wl3reIXSkSy6PxX6SdCY8exyI/JftOCWgdqyJ4Cxkc6rIOCrx29hEg2h08yeJzZWuKQCPWbH2xE1j+Vl4mnDX6/zCsO8LHdeS7rFWomNvBP2ys4yL9fZs+vnrn9/oWOEU6y4oaoStonod8pjUNAuKK9jsM5Gv3EQXWpivb8sonRkSacH2hOIhn3Jb03mcZsRhQv3JFLFI4lOWSn42JbtPNZyEGyXI5UJzkdr0fYrUQkE5xx7Nmrpl4MYomWs1BhP3PjuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 21:16:34 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> On Thu, Dec 10, 2026 at 04:05:57PM +0000, David Laight wrote:
> > On Thu, 10 Dec 2026 19:11:47 +0530
> > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> >   
> > > +	/*							\
> > > +	 * lqarx/stqcx. require a consecutive even/odd register \
> > > +	 * pair for the operand, where the most and least	\
> > > +	 * significant 64-bits are in the even and odd		\
> > > +	 * registers respectively (Big-endian register layout). \
> > > +	 * PTI mode attribute gets us a register pair that	\
> > > +	 * meets these conditions.  
> > 
> > That isn't really right. Maybe:
> > 	 * lqarx/stqcx require an even/odd register pair with
> > 	 * the least significant 64 bits in the odd register
> > 	 * (on both BE and LE).
> > 	 * So the hardware does the swap for you.
> > 	 * Gcc's PTI mode allocates an even/odd pair but, on LE,
> > 	 * with the low 64bits in the odd register.
> > 	 * This is backwards (from the hardware point of view).
> > 	 * Resolve by defining a union (that only ever exists
> > 	 * as a pair of registers) that has the u64 fields swapped.
> >   
> 
> Will add this description with some minor changes.
> 
> > >    The field names in the below	\
> > > +	 * union refer to the register pair view, not memory	\
> > > +	 * order.						\
> > > +	 */							\
> > > +	union {							\
> > > +		u128 full __mode(PTI);				\
> > > +		struct {					\
> > > +			u64 high, low;				\
> > > +		};						\
> > > +	} tmp, ret;						\
> > > +								\
> > > +	__asm__ __volatile__ (					\
> > > +	entry_mb						\
> > > +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> > > +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> > > +"       xor     %[tmp],%[ret],%L[old]\n"			\
> > > +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> > > +"       bne-    2f\n"						\
> > > +"       mr      %L[tmp],%[new]\n"				\
> > > +"       mr      %[tmp],%L[new]\n"				\  
> > 
> > I think you'll get better code if the above are done in C.
> > (The compiler should be able to pick the correct registers earlier.)
> > So in the 'PTI' union definition add (say):
> > 	new_pti = {.high = new >> 64, .low = new }
> >   
> 
> Wouldn't that perhaps result in the register swap for new_pti happening
> always? It might be better like you say if the compiler allocates the
> appropriate register pair earlier, thus making the swap unnecessary.
> I'll run a quick test to see if it works in practice.

You can always hope that the compiler will delete register-register moves
by changing the register used for the result of the opcode that created
the value.
While I'd always do that when writing asm, I think the compiler tends
to do forwards allocation of real registers and ends up having to do
register-register moves more often than you'd expect/hope.
On cpu that do register renaming (eg recent x86) they can be zero cost,
but they still have to be decoded and fill the I-cache.

Here it is possible that the compiler has the value in (say) r9/10
(with the 64bit parts the other way around) so it can just move r9 to r11.
(But I bet it never does that.)

> 
> > Then 'tmp' doesn't need to be 'pti', not even adjacent registers.
> > Indeed reducing register pressure by using two cmp and two bne
> > instead of tmp may be overall faster.
> > I'm pretty sure you want the bne to be predicted not-taken.
> >   
> 
> Not sure which might be a better choice. As a test I tried using
> C11 atomic_compare_exchange_weak/strong() in a test program, both
> GCC and Clang seem to prefer the xor, xor, or. sequence.


Don't believe the compiler :-)
The "bne-" is statically predicted not taken (I just looked it up).
So in both cases you never take a branch if the values match and
always take one (mispredicted) if they don't match.
The code size is the same (4 instructions), the register dependency
chain length (effectively clock count) is 3 in both cases.
If you compare the word that has changed first (probably the LSW)
then you branch out earlier (slow path anyway).
The 'two branches' form needs two fewer register - helps code
generation in the surrounding code.


> 
> > > +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> > > +"       bne-    1b\n"						\
> > > +	exit_mb							\
> > > +"2:\n"								\
> > > +	: [ret] "=&r" (ret.full),                               \
> > > +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
> > > +	: [ptr] "r" (p),					\
> > > +	  [old] "r" (old),					\
> > > +	  [new] "r" (new)					\
> > > +	: "cc", "memory");					\
> > > +								\
> > > +	union __u128_halves retval = {				\
> > > +		.low  = ret.low,				\
> > > +		.high = ret.high				\
> > > +	};							\
> > > +	return retval.full;					\  
> > 
> > Just:
> > 	return (u128)ret.high << 64 | ret.low;
> > should work and may well generate better code.
> > (It is certainly smaller in the source file.)
> > I've had a feeling that 'hi << 64 | lo' can stay as two registers
> > rather than being converted to a 'register pair'.
> > In this case that might completely remove the register swap.
> > 
> > David
> >  
> 
> That does generate the same code. Thanks for the review.

You might find somewhere it is better.

Certainly when I was trying to get sane 64bit code for 32bit x86
You needed to avoid the "A" constraint (edx:eax as a pair) because
it pretty much always generated pessimal code.
(Even though a 64bit return value from a function would be in edx:eax
if it wasn't inlined.)
That is likely to be semi-generic for double-register values.

David

> 
> --Nysal
> 
> 
> > > +}
> > > +
> > > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > > +__CMPXCHG128(_local, ,)
> > > +
> > > +#undef __CMPXCHG128
> > > +
> > > +#define system_has_cmpxchg128() 1
> > > +
> > > +#define arch_cmpxchg128(ptr, o, n)				\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > > +	__cmpxchg_u128((ptr), (o), (n));			\
> > > +})
> > > +
> > > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > > +})
> > > +#endif
> > > +
> > >  static __always_inline unsigned long
> > >  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> > >  	  unsigned int size)
> > > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> > > index f0adbf7ecb7f..f9b5e22dba36 100644
> > > --- a/arch/powerpc/platforms/Kconfig.cputype
> > > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > > @@ -129,6 +129,7 @@ config POWERPC64_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
> > >  	select PPC_64S_HASH_MMU
> > >  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> > > +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
> > >  
> > >  config POWERPC_CPU
> > >  	bool "Generic 32 bits powerpc"
> > > @@ -163,12 +164,14 @@ config POWER8_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_64S_HASH_MMU
> > >  	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config POWER9_CPU
> > >  	bool "POWER9"
> > >  	depends on PPC_BOOK3S_64
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config POWER10_CPU
> > >  	bool "POWER10"
> > > @@ -176,6 +179,7 @@ config POWER10_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_HAVE_PREFIXED_SUPPORT
> > >  	select PPC_HAVE_PCREL_SUPPORT
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config E5500_CPU
> > >  	bool "Freescale e5500"  
> >   
> 


