Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E6E9606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KHgL9lOR
Received: by kanga.kvack.org (Postfix)
	id B45696B05B6; Mon, 14 Dec 2026 17:34:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF6E86B05B7; Mon, 14 Dec 2026 17:34:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0BFC6B05B8; Mon, 14 Dec 2026 17:34:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 750BE6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:34:54 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7835812023E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:34:53 +0000 (UTC)
X-FDA: 85544044866.14.2F05AD3
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3AB0E140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:34:51 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=KHgL9lOR;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.48 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797287691;
	b=Lh7VIhhigVa7VRqIh+/Fi6N8rOBYdVlb6Zy/VDyX8cI1WQq4VY1oWuIEA7ooFRaeQv4ywo
	+mzcg63+n4XYH/kJ51DeAUCShiIYgpvoyRGiC5cVhZUq6UK5LnOdItlRs5wDIy/bIYUIPv
	/0PEretGrs/S6/sz9VUhAiNoHjNW57E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797287691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
	b=VQ33JEmxmU3YTc/RdhXbbBwWSjxpSZCbRMCvAHWGMTp9lk69F6jYO4+ha2g2RH3s8MawSw
	8fNarmi9MlHeCZ/AkWJnb+uktA3PATJUL3OiEoMl8SIyqERqmOIsFren/Iux4W8uwQEUgI
	HVaFruwXzMmoM/J3PjqRVMjD9LU2siM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=KHgL9lOR;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.48 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525b413cceso23951466b.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287690; x=1797892490; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=KHgL9lORqyFnrouvRtG51guOoOgqqn9ZJmDKfgeVPVCPsXkWsEHvzKLhQMS+MPT9EH
         xpGt+WDY47XGo7glRMuI6avKRLX2f1kfc0Nt6FLZld4D2AdVPod9T/BKQwCNC0/qMnK2
         3ZBG3Bgw/ll6N/yovt4bwouF8p6XDXdlq0rV0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287690; x=1797892490;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=igyzY/ISFTzxMY0YlUolX9MAHaBm8aADAguS/eafUhfzTZvo76ojAZrEbKeHn6D5GC
         D7P0TbD1ApMR6h9odN0Z78Gs4+DCHITfpNmFYoCWnH7b015cjGLzPNnTI+uEiKyKcZ1T
         qlFM4NiQnfLczRV5I9ISBbebo7wirSpZhLZ0ELJFODBrmSlR21v+JjnkMRhEyw6ioiLz
         UniCIlc7eSSCk5k9XnlR+e/M0SkGMJuyz67tIqzc4CaYcTbKmH+8AuYpOwPLLhzXMtj1
         1Q5+gtEj9LVphocR/2L8TKcc+J/7rrj7pEJSaiByrAz20BagEpjyxL8NGq/Vj1oZ1H5n
         G0jg==
X-Forwarded-Encrypted: i=1; AL+hErFFiFlZpO6HchRQKcAL5+CIFqX0NLPi1vkhgRDnnb2GNPWg5Di6xOSJAeFqfsH7gKjaWLMsEcOppA==@kvack.org
X-Gm-Message-State: AB4q+uFaR8ofOkDINueq4e0UwOAJsZRySMUWHYMSnBuCrxMd9ZHhAL61
	qe6SuW7W41mZJJbzXYAtUSB+3t41IL6hjWczt18hkVgQiNTflyIIpnpPBBhCF+ykxg8iE+/q+eb
	zeYshy9I=
X-Gm-Gg: AZFdTZdL4Qe8X+5TIb3WjTa/a0yuyCehNhI1zko9izxAMTn16QPLNEs2RWxAEROqxB9
	X8/BsRwfIEc1X1oL2AzYMgkXfjiNMqYd6nD/lw23WpDiUSRgE4O8VLqcN42XM9XPOkiuFGx++Dz
	eNnE24V+kO2s+42UpsfBsaUba3SeS2Bawu3NfPFW6HpwznjKra2LSUuaqr4uZPQu+oRsMxIq2w8
	aJvjGLYdMosSdB8rRP7EN8Y8Y/nT1r+k/7d/NbP/pWz4RwlewZ2V5pxZHe+nGfFtFTO6PQfnAWZ
	yrI57R4vOZK2Hr5TKfjj086sJzC2LGYD1l3kCqtg/os1pIYELodQyf+sS2r7NSO8DVltkaAJsbc
	YJ3m52iV/8KW7blSrCkOo7P8bOmwJHPS1zSnUZuBjrSI56AFuR3QEAJBl+VnMJz6M5u2nndo1WQ
	NDzbo+jMnmQZzvBL0JlTGUMpIokb0jGYOlB6jt5NfcYAcQtOfAxNyk6q3Bk8wX3+VDeexDkARvG
	bFY5TiTidl+799I0Ulnvg6I2djlMu173XdcaEYQv/YlmakhZKiIhd/DrlRNx0hFSj8CPhwwxmQf
	H1xpNO6twxrCHWGDJ6A7w3P/VVqtQ7Oyw58VdLIY8YwdvOqNXiO+JSRomhy/No04SQpT6tE1UKp
	9N0A=
X-Received: by 2002:a17:907:3f0a:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c564b36ac22mr25595566b.33.1797287689559;
        Mon, 14 Dec 2026 14:34:49 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c564f3021d1sm1195866b.3.2026.12.14.14.34.49
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:34:49 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55d67e5a29so24341866b.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:34:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhRxuQlaZXENUIICjD3/WyLa/gGFgrk3Kxb4iYxpzNaosrAYbp015NT+6UZHIq3BEFY2WgVZXYJg==@kvack.org
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3hiekzkne9w3xuybymzrcynorajm8ycf
X-Rspamd-Queue-Id: 3AB0E140004
X-HE-Tag: 1797287691-341457
X-HE-Meta: U2FsdGVkX18UpD7I1vkGAv7WNQgVGox1FCrODnFM99sYRQzGmmUaqMcdMwR9VB7uCeHwmBZfaKuT5WiM62jaCQdW8t201BhN4krJB5alfwheMuhaOEMUxYCeOGDm5UhCjt/0G/Ey38dLt2uHC+dlNf8n6p2bsAKeo5AJQLGOXADPZ5qRttJqKD9eqANHpkyMaiIBw1kDB/SqMQpSYq4kdl9pwRVSk79xje5oCl4j0T5cMKTyhAp7MMOSPCLWeuQA45FdGc/kpyJS16wyhVrsFTJZiPo03I2oDLD8oMinI+liQoNfgZlxIXAOkN33zHHbbs2lFx/0GpR+HBJMcv+O3dBI/JCJ/t7aY0R6aFAvn4lloSFwr2CEDnV19uNnopmRhw/FILPdz5bNtRBo32lwYfuQ2ZO3MywiaE6PNE6FS+aWfINJZGEQFe7lWfB/sBzeI7jVPLFX7ANeSmZEmh8wfJ/q6+ml1erl/yTLcnom19kRrHk32QFp9c6zsw16hHJ5zqlTDlGbu4UGBSOY13D42ZryFv4gql1b61hv/YPzkq3RAwurQdEoQy0008GMRH6YCW76jzj8b/jlreQw/ZLGNIwSgCz0+IaeYW71FFqBDPAh33OGCQnVfgu4RkwRD1vMwvQqjKlbY7SjkjlHcywtWAEw+VbTRFqXfcNYKKAtSe4x5+zDusbDTemRldrnAm3AI3uHVKGUB1GSx+GMvJUnPLbvrvSg6BxDx/0jtZM74TGA/mIZHCWNAkav+SNzDDrtdkfcv/yFdPkN8VWouIfhzOdIYasNDdaR6b6xfL1t7AgANNW29/mUPScWaF3TIOAW/msmYgq8N6IsdfgWj8WSLHPVq5DafRiAaBWfkHJPtGKDIIg30OU552si10oVT74EoyR/vcPfBPG2iNBj7qYmxjDfuetOVUvLZimzmtXnnVR4o7UNGedzWrsHG+Q+iHgucBiS6vjs08Z1N3pOSFV
 Ztnez2JH
 YIoLGblTMXyoeGTCYLRUNWqrEcoItw3MQiILeMGrBaEsmFLrW3YrrVZSR0dJhDOtEeDNPlazr2pZdD2MdIphYYOl6jvkBIuYXFs0IX/sn1drkDS9HGktm7UUYecW5TaR7wp0TJcuk4AeSYyJYIv0si0vObh/3L0XXVFmO03luCAnkupm3iqCAReYjmhH3O0vUyyPnyk6zMpJeoLC3RtN/K4g01Bw1hNORv80plHuB1wSbm7AgfbJdVx7dG+pv4qiXc5Cc8vgl9mIHZmVSJHjM6W0Flizzyu5kCaChJiyb/axMdNuNQthumqDv3jI6uGgPyDtQjXWaU79XnzK07p6/lBevxJY3JgGsJZoNcviG9i0LVGwFBZ5/qSMunt6EzMk0rPHviJwy12SyVnnGQcBFgsF/hs+JY79uLM6PScJ9XNWimTIfffGSB7pdImW82+pKDnsevdLocRVHjiQHzx1AdodzInGI4QFfzED/LolrYRyf1/9kTHRC550lg8BidEb9gnfXMHKyhjOs5BpIseR0UJAux+x2gT5CGDzjQTawQwjZMzkRTIwPxXHo9asKMwnFJHAMyxgdqWDyrFqOPZLGYLDyLgikhwGGaVtUetdvK+TQOXlHOewCl8EqXbz/r6BUdtGwuSn7ohN2ioyYdplA6hu86X2h45ehvvak08Xjipy8CTg/hd+csvaUB+7XbhLGH5NKafEDCgZ4n0vYXZ7fsFV7BOIOKzrNz97WLlwSftdU46l0FGo7qEgpQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus

