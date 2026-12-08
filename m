Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34FA1606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGhiyyO6
Received: by kanga.kvack.org (Postfix)
	id 3185A6B05B1; Mon,  7 Dec 2026 23:26:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F0006B05B2; Mon,  7 Dec 2026 23:26:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22D0B6B05B3; Mon,  7 Dec 2026 23:26:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F29D26B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:26:00 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 762E840BAF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:26:00 +0000 (UTC)
X-FDA: 85519528080.03.D11455F
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf06.hostedemail.com (Postfix) with ESMTP id 948ED18000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:25:58 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yGhiyyO6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796703958;
	b=INFPbrSUDOPOivPWDUMFrVFieeWxlp7vcmCelYX84vKeZGobLLk/N/1xDwvx4ecsIqVSaS
	I+Om2bSDrbmWBp5yWyLDPAlbZC6G55/RBLyw3L05Lh7iS25cPIVgPuECTmtliLhz//Av1K
	DpVkskac0EIDedM6b2G/GYMMm/5yJPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796703958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
	b=XU/fmjIuDlw/AzB6AUaFb7jdS55cqovk+RaKzqFJG8OMLzPMzH8IhrCfs6cYRQxmT2ClSc
	SBicVLcyhqDwD9burboKSir9JUhLryTA2q0U3CNo2Eh/mUJvrt5g9aHnGXr4hRQild48uv
	sEnDqN7kdVVr24TYsQT7ZdN2Au24nIs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yGhiyyO6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso202406a91.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 20:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703957; x=1797308757; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=yGhiyyO6fxpj2ka90IcjqW/icA5L5oMQU14so2UiymzlsGh87NE1VaAnQHLCphFGAL
         dYXRReTz4bizY3z1jHpY6eCSMzpSbV5l0s0udsOgWAswPwpWBhN+y2fqxaDLrLWTwl5B
         c/5t1S2T5KSyOkHvEIsIRUZaLCqcrhQDUUeUB2EOlazOkuV6SlPUuL4Z2QabeDIYgFd7
         Z4bA0yU2tG380x+z2I4u91hUaKTx6g40hmckxffOMgRbK2u3OtAmJFqoSiWR6RyojpQj
         1bRFpuBhEFFoPgn3XMsV8VOpO59F0PIsBpiBdB/kw7gWBfGHKJCNgOiZ4ow7mlzVUlIS
         n88g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703957; x=1797308757;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=q+PTA6npZTMuUU9+FNrArUJSqBgm9plMjktC/IrWCL0RTkjq+rjcrErn+cmWJNXRf2
         FG94n3zug+A2/kO+ZeGME0HVEPbkQtryGCKLzE7FUjjWdCyTYC+V0uRCVseY1mVE7vSw
         Oq6dVK5NZ618BlLzjm5Q6arzxiAQddPkHTm/S/2AKTAXJOXnh3JQyIzKe1XorTV6faNl
         lrH/UyGkVbrYHaxCGUgJjzccn/wSTgi/WIcEAaSWEVkU+cmD4/gQjivhDsh8idEeFzCr
         D7zx2RkEdHGU0a+WhfRMBZDTZPiZ6Q8C8xklvuZLri3ewblcvY2naEumc8SAmbQB8voj
         9rbQ==
X-Forwarded-Encrypted: i=1; AL+hErEfF9RKCQcuj+aIvPg8mtYTo55PmBGc1MuSxAOU9QehlPUUoGT2wbl/OdMc7Y/vRPY0W/LUfbxB3A==@kvack.org
X-Gm-Message-State: AB4q+uF08fBh3ZyDXpIbu70Jd4TMMhhFb9LH/5xzTj7/V6b3TCLhmybg
	YPEXtAId84thTAqPtAiOtGdCI1vdJfBxyr45Pgjcudk87lWjM6n48wqR
X-Gm-Gg: AZFdTZfKCbWgQlTt5HR86AqYNanM2rej4/NcL5SngGhpc1eRUSne54d6o+DGvlEjJkD
	mmkdnv4qwe7BjqEc3MORSdcxHnkn2elTTbTCgqQbVubYmzfAyYQGcczgrL837uqfZNEo3DzfSvO
	0mfkTRqNG8OcAb+DSSD36u4fKcgvPlZjyUI/IsZpWtkw02eyX5WZjBtHUc9/n0/sN9HdCjzfpWx
	j2cBDSrq997Tl5d9mbgZ0BffxXoq1dUrl0GgEIefd2N4beKIwdBHnUQP/Y+kpxSn/bCtOATI+Dg
	EZi8ASSizPIfysmpCaB9tEUTPQzWPItjFHQFye8VIEksr7Uv5inRQDcnNosZKY5Ye0OQDVofSPl
	s+4GN0/OZ2ud1pby9N4iUuut5BU3aEDmTE0EX9sMgCZd5mq2gyOFiD2isMvHn8AuOBwtfHgMe7S
	Z9OTtz+OAjmMO8ALISAbsy5MqAtT2BpvaI/hiBMsp0zTYVdGXxAXVq2A3zrzQ/bwjdldyWoq4O/
	aVZ1XooynXf0TM3sqX1iCTbCnkRndiCa+mrP/AFJvp1Zf/+e8z5tPknso7BtcXFJvhzWkPwhd5b
	G+mY4AF6T8J7kkxJpmEKXO/uigYf/x0dKPDpZvEa6pCTPoRPjVGpqi1/9wlDr+uRqjl6GMfX0io
	hLdkQcFsjk//wXk2vgWKIZ08BSk12ET59Hw==
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr11189215a91.37.1796703957495;
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm2095174a91.1.2026.12.07.20.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:25:56 +0000
Message-Id: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <linux-mm@kvack.org>, <akpm@linux-foundation.org>, <chris@chrisdown.name>,
 <acme@kernel.org>, <yonghong.song@linux.dev>, <eddyz87@gmail.com>,
 <martin.lau@linux.dev>, <nathan@kernel.org>, <nsc@kernel.org>,
 <linux-kbuild@vger.kernel.org>, <ndesaulniers@google.com>,
 <morbo@google.com>, <justinstitt@google.com>, <llvm@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <ast@kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: gm8h6jy44qfpuh7tny38hqad67mpqme8
X-Rspamd-Queue-Id: 948ED18000E
X-HE-Tag: 1796703958-399666
X-HE-Meta: U2FsdGVkX18Vq7dGDeeZE48d2L7nOHV82F0ZjQdWHG5KL1jlrMg3/tDmAfBZyXU5Ezib+159QYGrtMFYqErsKTQmtGTcaVWnIwi+2nFNggk9fTCvD6PXX8hdn26VQYeNeRc/t9ry4xeLJksIGS/67tlOwoU1V18tdUzazk5Fs/l+xu0pkKhvM4HGB31nlK5WyXy2vfonzEhrb7KMdn38FzMWVLwvrNiAUqLzxWRskRTmZQypHxu0cJYMRJwuxQyS9DuWRfPJIZcR3yUozckXz7rVZkVBCej89txA1UpEuv0C9RUk0junCh0lQT3MdJBRamO0fsjqKtk+wg9xLZawY5MWe9V9/A0oGxPdZqSKiOA3h/vxfyK0H4h7JUyp31cVPcZqVyO6pJThvGe+aS/6/n9Di/iZf33XRrw8U1CsU/DtlFUr2P2kg6NRmb2pqKYB1Wf+PT+/rWtLMGIvXBmIBYuAOAVMqB7rNfAK7mcKyHASFRIzk3Uu7YTw6PyuEAbL8JX7a5naNTuvrN+TRDgJDb+cCkVQeQOw28PRPwGYXYXJq8CkBxs0N+gcHL0tRD6+B2Kz4CpNmV1svWSxMGDzKj/MjDeuY7rpzqY3SPmvhoIbTEl5iKCrWlZgqVqm8q5FQ38EdbISWQwFyd3Gx4o+v6lgWmL+g0hjdUg95SPDoDkQV5xYYdASq+EvDjXlnXgvl2/6DvbcVTx+vpIKixzXDxYM2i1WA4yz/1X3ww8s5yZ8oBTB7/DvfIsW27umdfdnRGWW6VzhzMvvGVarvaskxLGhBnEvOfpliI19reeSDFza1L9iwCZOPm9NNRJuCtu8Lmx4mNI7sI2Ime2kaq0qTA+kBKYi8y0Ud22UHcTKyuO5/O0CqOAUEntPkXgRfOx3QZk3Z/xgk9qZuz4j/Vu9FoNXDe0eOE97IbX78JJJlzEE6UVS1lZIUcUMomF+pLvNjKzcL9UkuSVpnfLaSC8
 YO2sHmIa
 1VjcMybQuG3XqXmOJD3HDgzz2MpEsghDSh5zxozYS8SGgtMuom8pvUd1xAoEjPiG+pIOr5HEKZZ8ik0d5I73EW9iEtHD13n3rcvL430mqBGjQIEQCnLxj11pURIVyluNGD4WYqLP6KrQMeXX2G48rb79WmK3+lWm+PTV2OhdnyAIx8uwLJjZV4mNinzdzENoaoEB9jzy/CXeJ4TGXd51obuZXEcUvh0/X9ZjCSx8AX8QS65/pU7tBmYHK64Ilp8RH75CMj7ddwsfkP3F0TageXWK2I8HzAofMyTkBw+DwxWDAOrJeP5M5jCwQy8Q/ViAkcqEJ+Rn6Tc8jyODm9Y6HtjvQEv6a47WXlS6jXBt0rxIE2+mDZJAWqoJkDE1ayBIcBtrLAoZdfccb1hnXRPguOMSwzaGtJfaRzV4qR/gs2YDgmggMe/xL8w9+6Aj/Ef6YowP86t9Y8dyie5Y17/HiA41U/85RbxVDWqcQeD6TPx4LNJ/UznzZKDl5vrr1yEP3Dv9y0FMXwCe4B+zNQlLYYca39/KFhXKfngf7NhOPG2yjqDfzPYohoexOvaO7CEd/Dutd/LR+j96SH16DVIWBDsCx9+c7obxUdzG4AQGBy/n5yoxgXcXY0E8rRGorpXqZIpjVABVr/M3vg3dh84uTQaR7TR4f47cgaCFvAp+4Yj/Mp8PTQHVL3HMntW1/wQ3loYvivmD7mMt9aaInuY2SE6zYQm1qkZZJb6NPge5G0P/jz8dNLtUwus2If+VRcOUUHXV3mRhNpe6KSrqOKaTlREgh6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>
>  include/linux/compiler_types.h | 8 ++++++++
>  include/linux/percpu-defs.h    | 2 +-
>  2 files changed, 9 insertions(+), 1 deletion(-)

Nathan,

this is a prep for GCC build, so kinda in your domain.
pls ack so we can take it via bpf-next.

