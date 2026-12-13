Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A54C5606A329
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEkaCLQd
Received: by kanga.kvack.org (Postfix)
	id C9FD76B00EF; Sun, 13 Dec 2026 05:55:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C77376B05B1; Sun, 13 Dec 2026 05:55:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB3996B05B3; Sun, 13 Dec 2026 05:55:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C16A6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:55:32 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2E4271C47CD
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:55:32 +0000 (UTC)
X-FDA: 85538653704.19.7BE6CC2
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf02.hostedemail.com (Postfix) with ESMTP id 427198000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:55:30 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QEkaCLQd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797159330;
	b=LyujU/v2mWmQgTOcUtB73Rx3Gwfjajgsyy7oxkHy1KznoX3gi9mQFUEWe4uxIwQ6uk5ZVC
	uFdpkTH4dCUJLCMIIGHE0AozgGIOEHhaqCtMXp20r+IBSmUdFyMklPL0Aah6jHXRa1prCq
	rBxY8/niF+nmiP8LPRKKYfOl5jBqDG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797159330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Wm0QyRIEPjakic7mUN7sGizzmy3C4v/Uzhhlceu2gw=;
	b=wzggVa0FIF36zOmp4ggKJmWVHaVM5nIW9obGlXbjW3jFzyHhrl6Kpow50muA86988cZ3Rs
	sgLsLgSQPn39Qpevte26OKGkDOueRzECbgdlsP4btFIKnPSjnlzj1nyFJADTxVdMLiCLjf
	oZBtXzzT0KixwGY4l5QNIgizbX+Em/Y=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QEkaCLQd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd81927addso188985e9.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159329; x=1797764129; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Wm0QyRIEPjakic7mUN7sGizzmy3C4v/Uzhhlceu2gw=;
        b=QEkaCLQdyeNbyisVU3wJyTPaiF0O2BjWtL+i+C2ioxZY2qi9t/00gBGvy/hjd+zgax
         CXWYSIKscVnUu+zlYR8XP+Jhw/erUhcqR9Bw7EFdrAlr/94/Ys+T7U59OSGMFpdCkp+7
         oWxJdG0BB9ho/LxL0dABgxU6yY2Bi4Y0UO0dVtt21vo8CwmZUj9utggUpnro31OddVPH
         PQgq/7NK7Z8Jb9dm06x6MC35JO2z4ULZ4z0wjOrE+6g3DjUzd9CnRcswyV+llRYcj7oI
         +9yKSK6bK7qQ0sC6YiZIBMOQ2mSHMB7gAe3Rftvpc5On1jhm8pZJn71+gSukkiH/hm9/
         iy+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159329; x=1797764129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Wm0QyRIEPjakic7mUN7sGizzmy3C4v/Uzhhlceu2gw=;
        b=vTtiTiFZpkLpYvO1/LNRPWa4L3cr5ocJ5JxR38qk9WfoaTznEialvfPl/+j6R9PQ5m
         QPqT5Pzq6KkKHgudEyZiakVxUik7Jm7kmIt4vpziIudegF5yj91Gam+1cx5sPr3V7nFQ
         1UKjLlo8kNbgR8Z3hnhrPNyZUaeMfWK6HdCkj3x+4Q4qzF31apvN67HZCyg6neZoJqUo
         5L5fzI6WioGUlPUCiWObWWv0Y2EZK/gzwgsOUxZuwatyU7R6uo2UeJoPoC5lFSNkFcUZ
         CorOobyGnI0FHF2OKQE6briS/sYyp9/5253Jbuy9ZUsO38KGE/N5AsMgoCq2Z+ZP9xgF
         BPIg==
X-Forwarded-Encrypted: i=1; AL+hErGshIOaq43HsoaGcyMnCjmUQ+3lTLqevIFCt42kUJYOCW1gJGD6Ooa3TgF4KEB2RRAe2BxtLWR5mg==@kvack.org
X-Gm-Message-State: APuU4Z+kQS6W9SFrKWyAoiWyUNwUpl/aO4mhJCMlT07gYV2Eh4JCf2+f
	IxyKnYda5eZkwE/qEqP7DlDVF/qVpKfkgjk0p/p49DA/75NxQE4NCCMU
X-Gm-Gg: AZFdTZfMEgcmYrfSFfVhdApYYfByZZc7NDZa87WiQaWEu+n7IsA2Yby1gtIP7EcWbJe
	rNkEGbLZ/46gPAXL4+AvaYVBQjaQeygwFxY+SRQYkSfyBwAyrhc7iqsXfR5tkLO6QbdMX9TfyFe
	98gcOF+WFw5chm1E+W3ZoK/1k9PfrQqiR7X9oWnVifSmU8xqbcHbQZ6qqiSSzulKUTdUi05++m8
	omzNEu9OBYdux4aI4IEWjH2tiJbZct0VotHU8vpdm0gTyJggtJ1PYWq8/epccF2eWbFPH/lhG6F
	ySM+UvBpNkRdV6O8TXYReAchnq+J/518h9MUQq1oWTSVmTJX/vgWcBxhdX/lSj8Q/yY0SwPsWEn
	GOS9SOJUoPzQ3YGpbDPgIcw7Dl4odtobnWXl4esSACupIndogdMHPgoG8OguAE78mhu+vj1y35i
	Pj7XP6L3yYmPfvd+tF+LQk7SHbNurr16ZaZSOULKemJIcOALrvgZORzHpwF7XOItrUISl7oxvUH
	lVNsnwx656/oJiTQ/Pys3pOS+QkMcikbsvmCe2k1Db+6zxCItAilozFPFuraTe2lzwBz/WSS8Jy
	+6Q4QfDoF4xOy6dQjD2Hmfk8t/Vq9Pb8ckgiOVhnVkyB3ybDfaXRIkXZ
X-Received: by 2002:a05:600c:800e:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bc67b9d3a0mr30743365e9.1.1797159328587;
        Sun, 13 Dec 2026 02:55:28 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm3187880f8f.39.2026.12.13.02.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:55:28 -0800 (PST)
Message-ID: <79f90f1a-7fd1-4720-b677-3f7fb09cbf47@gmail.com>
Date: Sun, 13 Dec 2026 11:55:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] userfaultfd: UFFDIO_MOVE fixes
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wir5bckx6bixkqa7yfxbqpmxfeh4d53k
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 427198000C
X-HE-Tag: 1797159330-778022
X-HE-Meta: U2FsdGVkX19T6KNy5woDc/KXfR2dojYthYCMDJnUJMt2vBRoCtg06Kj/61RoN3FmGWrQNHj0fvk+Vf2hvjCKNq7OCOlJIG9XvdVG9dfNk6Fk6AK4+rciFllkf6knK3Df3Ai5Xthue5FS5KG4LAmpOHvWtU9rmUWFLtB3qL8WKNf5GGg6Jb9Wt0E87AG1j88sR4c3RAtAvHmeqgZZD/lgQkJWD3GcY1iMl8wCPDeCJs42rIcB0IK67/GJ1bN0qcucdAIkPOwrIcxhtvTZGAXV6uWegUdtoMk6T9xMdwYbnQD1y+UPgW1RtVwQWNdaJeB+RgoFuG6RKt+8rWHy6DW8JsqY9Ca7nnguL/k78XcH3sqVR5hd4agahrZ+PXGw0PwMx7PlNRTKCFOr/AR8/MGl0RnFUyBAsewl2jX5JAQg4AVeYuzQ3X42UAZzh1yT1+ay/jHByk4+lASgvercXMERqdMQ8LPfYGN3K3GXYE9BnZFeLxTcMN9t+OBQ0LRA4QqDHf9SD+fK3p9nVz0k8NzvleFSah20Zv6imqQZr2M+KxnoVqLPgacePbUwUBWmHZx4GLqHidnLI27eruux6RK4VtUVHjxjFxRV7T2JPd4EzX8wOhIBOTAuZT/zMFFE4juJbRIE+aaFx8n28IXw1LAnQ5qk8DNAGlNBXaDmRCqFKX0SGRDpRD2IQFNR2xqW11kDH546XPX1xNZSSxQr3+FUv26ymsWqB5J4lSPOCFBqpZQiL96h9Got6iL2c0Vng77IRSwldMypch95xaB4BlAzgqNz1DUyWDUPg+5Qx5PwIi0D+HGsFheMDr8jxi2p4UEquNZ0CzRlCWauaQwMirgZjun84ivnz1xkV37feOYuSlqRsi+kZGccALc1C0Bw3EfHHgkNh/usyWFIbT2xk2MS6bHv4pA1z8EpX2le4hNBgau2zGHf1OvIPxvQCjDHbQMfL1nHU/zIckv7HIwtrfl
 YWN8XHqe
 SM5D6FkcVOKvzyjaiylP316D0YeS0l6Y+emukd4FK0npk05hxHaWxSH3CszxRU1CmKR+BKBub3VVThZE4Ska2YP6P0Xy7KpGKx/OZvGKhJwHJ+VIO3kVV1S1PR3PokfXWOLCu/b9wRSJv0tGMC4iOm2iM4mk/nqvWRgAa2gRO4G9kuS60xp0HDA+BIfkaJbdp3bhJGvnMxcHiQfH9Y64sFoNgW/qS7ysovLRG2Zi0lHcOp3BY9I81tbDy0sYCv9qFeX/Z418ZC9sg1FOVmVzQLuUe6IrkxrA/MyEhH4XiFsIBOHGmS7cwUwOelSxXtxtWwJ8V750C0WBrzVg8fKuRH6NtM97nDUPcSSgSfXMAXUkM55O411U0Dlr24ZSa4f0mgIZwnA8TlLTLFHw2W/Db74/MiiQLB6FAKaldAgbr5zX3EyPStQvIN8vwSYhkTDNJ1SZ6Z4Tu75KQFccPtCdYKkWwAX98EIQaFphYWZsJ3cCoXFHT/Z3nFD+lBWWma1xs3xNMPLTYTyheyMjywdvBoWhiSiWUW9g/xi7/nA1cWm2610CLAXi43QrclFpO7gjckS9DGrhKJtuea6PIkjOE1/12IrFBW5c8kgJS5qdPaLB50TUeL2YfzMs1rGHLMz6+EysfOnFaaPBRBLxbc/dmDm501nvnWSiwikNM6hGyUcsPWyc2Z2R1zUcBhPu5Ec8DZRtr7VQsjpBUR1WqrBdsVOyhniVpy/U0Y+9X+rZjOtGIp/q1Or0FPGlNbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 10:39 AM, Mike Rapoport (Microsoft) wrote:
> These are fixes for two UFFDIO_MOVE bugs reported by sashiko.
> 
> The first patch stops marking moved THPs dirty, so a THP freed with
> MADV_FREE stays lazyfree after the move.
> 
> The second makes UFFDIO_MOVE treat uffd-wp markers in empty PTEs as
> holes, so moving a write-protected range with holes doesn't fail with
> -EFAULT.
> 
> Both fall into the category of
> 
> - Doctor, it hurts when I do this
> - Then don't do that
> 
> but since they fix something userspace could trigger and the fixes are
> simple, I think it's worth taking them.
> 
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

