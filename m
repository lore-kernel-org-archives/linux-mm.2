Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD150606A68F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhFyg8YA
Received: by kanga.kvack.org (Postfix)
	id 823E96B05B1; Wed,  9 Dec 2026 15:52:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D5316B05B2; Wed,  9 Dec 2026 15:52:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C31F6B05B3; Wed,  9 Dec 2026 15:52:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3F2FB6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:52:59 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AEBA9120547
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:52:58 +0000 (UTC)
X-FDA: 85525644036.08.4282735
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	by imf31.hostedemail.com (Postfix) with ESMTP id CD19D20009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GhFyg8YA;
	spf=pass (imf31.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.217.48 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796849576;
	b=SskdwyOnrexZekCIx/cZQoagmy0/hymQ8LKHHMlr4hsDAp+ZoUNJ0xgSBwRVK9OjsQsvk2
	0hF5206dC48FFSb9oBlCcS6mPUfPYxtwHt1cjn/NjQ4GJ/fDpCjSqzqk5ugeCpVDOywtQC
	jFLIlOglY4V/woprcbfTcO7wmyhQiws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796849576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=oPCfSQ/WxFTBFNN3ltBOyi5iactemQmgcAnONUsRc977QU/70Y+U0gYn8CJFW22Nb0jdEF
	z4r28WPZ3IbZOVfrZ3fCxT6SZuCxGDnTeP4gMpPZb1HhC9Q/wUNVcuXcrfZOfo17gX0eMX
	RHRSt20x3vq3gC+kSDXzBvIAJy0yk+0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GhFyg8YA;
	spf=pass (imf31.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.217.48 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso414533137.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=GhFyg8YAgxXb/idDAkv7KFdsaA4cAL5/pxE7gRKuasFWDkcdaUenJ7XaY746EMkgm5
         1XDlH5bZX+l3g2ApTfS1TUvz7QyImw6PWFDTk1S8Nxfqy8qIT7eTxjxzsqH9AE1q3/Ik
         wLA1jCIeNxNJYHZUSPPOx/AW2KrW955zrCLEyMRWQFFNauhVxOzS8+1KQZriiCIRuxcU
         kNfEd6eYESxPAa8Dln7xA/Vb9OwbBvS3Q+DHjD3O8g1anYnyZEcqTwqYn3iODJn5jvZB
         Bpg4FcaJ/n1b1clEhUN0iVBxuQdlytYL7fGPt5mcniiFkxquUsWnVmKqumE5J4ZKPKYX
         eCeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=g9+lvOGvEcdry6iWQV4XgmHqWCJYnavQoAseqnVxPR+8d1ASXrhoR5tRKTB7a7WB54
         rJXv4VOVU0izPY3hNPPfn21DxsHqtI+dcnrtqDLaEfpfF5JEfPgDmIWhUyQmrwAU7Bj/
         y1IHC4zFeAich3mv9rxY7SkTWIXSPUKJaje4941DoFwK8FViYUWnQbJEWQtPW67blZYC
         zgVvJEtLLOq4Ij8OzBXkctVhG42HWmP4KBqYMp2rzo4YH0Va61PRLew5I1vZ+6n3Y0cr
         RxRO8w76toEr1A2SenycKlbFditIV46pClxKHlLpqukE6CWa/ibXW/RiqcNUklMn5eQd
         VmBw==
X-Forwarded-Encrypted: i=1; AL+hErEpyeuXKDp1wYcHO7DqtG1dh8QHCjPJ/+pb14UhYhERn2Dj/T9F3g/GQDFC2vhdzjjJHBoMduym/w==@kvack.org
X-Gm-Message-State: AB4q+uE+9YSiCvsqnR89+l3MBw8/45JanGumaSdQqr94sVyXZaLzlez6
	PXJwXIdNVSjHJOx8QZ/TCWeci150CVW76CkhIIjPTc7y1oyf4XaaJ1Ab
X-Gm-Gg: AZFdTZfYHh8Zg74pCcMZtd73+rP+5cf6ZqNvk8gIZBahHe0YQxVuJWMb4rPwwNavrUa
	c1uryLxaxqMKlNhePZZwuLppjBpd6ZR4iqdfF7l95NeoNjN5bAp2cgagZtyAhnBSoyd4oaotkn6
	7KPupIJqW1kPtQWCMnwYv9+hb8AVRBa2rlzalkANt4rdYw0q0ioz1ZG+ucKKpqpuXblOteGR2Gn
	o7wmVFFRe2ai+Frju6kgSZCuSHGD/AZwr0dnSOn5/nev8TRlJXADyyoROrlxFCkl9SHc7IrpkBm
	2RiT/OxNmG8qr3P1oMGWZcprhCqeHwiHt2ZOM+VjZWTjNux7wYNzg48awbFcvX5T60VRji0oclC
	iAi4Fd1Wdz0yW+4SR6Q8cYMQCKi0q/uD/PqqDl9Y08rvf6EdM/E7w4CDK06J2KdTIOJ0lXKPbbm
	RJzUOJzug+KW2CljJW+Ehmq6yE7RR30GqWKJ2KKvkxM4L9SL5dz+bQBrtFxYhOEEDRJ35h3Rkq4
	fhSTaMC1/+xO13ddebl5uz+D6jLbEuEzhYJNQjUXemGCC23WMczbUAv3+kAHYJoqqTlfygLXRcN
	JsEH6syo4yXqKEBN3x3vJDF/JDJCJPmLhF1uzgrtCGIs1iteFWIL8JZ7sGGT0BLTCUa+M8BSMTE
	pNxRS6YRsmQSAnkJ7YnrOfa02KpfO89TOvA==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: 1boo6jefn11m8ojwdi3t15na58x4siqx
X-Rspam-User:
X-Rspamd-Queue-Id: CD19D20009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796849576-216787
X-HE-Meta: U2FsdGVkX1+iNEVxuwr+76c57Cdrx31sZD4kiD2YyZH1nRp6uzR++JpPZTX/Ie8Tc0ExPkHBp0AP/NXf4cM8K1E9Fk+QNYWWcFPOlh7Z9m/fd7Waw7+gR/fAGky9Q+0oaq2ujp+524Vbs1d4B5cglkIrDHzCIUXAT6+s7iR5GD/vm1b25Q3yo+3qi0Wg8Z/XbDgYxRtyp2AFRmvuPcplQJL0JVVPkFbgz4MIaxBNFiWSaJHIZ7nj/dcB4u0zZUU6aLWLZcTnyvy40//VWPRRrmmXqGIwYSyBqooA3pylbGU+jBft/JtTOPmuZIvVGQ6ZmCFGxsHxLZAJrg7sQEIzyaKl1KvI3yN68d5S4Mu/SmwwzqyMFyzmGRxUGe/35sJFzY4iK2LSglJm6d1XjomDJFzclnU+44rkf4PIbFpoAstMD+OdQadFyABPQUF/HK9K8efMmsG4MnTccx6HDSq2GcnNOYT8ASqe6DK+fpA8P8I0p741hXgdKlsJC7gyGjlFFIpKnZbIOy2tr2qgDQ0/vb1jKfVh+nM8aJGWXhWANhdyvpF1KogLHSw1iIbrb6MAVHF86x67tAwFaQyFg1pyel9qpoIg0uHYU3Y1rGLjuXD1wTW0Q1WSO7Qk+nbPqIAQST0/u85jf1/Gmccpjw5PwZ5xJvD3AOIujq6uT+MGyoffGmN2zqvsI44NxXD/11rvq16DusYjvDG8J2oMBoPsNNUD8mmSIP9FSxir2azhge1XdYWLwYDet5o5Cnbcf1EmWN0odmeOvqMo/4w4EAmk/gPF/BZEsSTkQQDgxaJ8jfn89+m16TnBgw2Pju8oDemNOJqcb5jAEGx4hDU6gHgzJgHaxPvr2YWrtLMCr/XK+rA4LKhIDi8IZ8M3FUBSpKOiiZd6D9wmcc8VlpBmKGf4eJk5yq3NLrqYAWiU+NOF9SAWDJSZT9EIv2Fr1fY0Er+oTRdz0a38jbsSbvVU6im
 ZHMaYoS7
 GMZ7yHhEqVnM1faHQsaqlULJqO7Yeo+hTDpY/OhXwvYJ+UqJ69DKU843qY+4JEpOfalX8PciQCfa9RVq0HPwIwuizL3RHATKUuisXfwuh2zQO3FCHTIT3fYGDY11f27cF97KlJymWHFxzP9V5Axr+w4XVZonxwt907h/UUzXS4FGAgxykh5Yo2fSM8Zh9NfqxibMkVKieaCaHnyvWe8qxE6PzQj0b22L7gJTAEFYwn4PtFjflBr4yOd0nkETRfzvFzqbwA6kh8Oi2wDKwgHiLpNgAF3XcQ0E93M9/Gq7Fjq5B4sFqYbN9nYCBaiILPmzAaVKSIFTK/PLm/be5QqGEqv2LJY7eoM7LzbXvUf2reVDiGCmaZ55nEA937Yv83JekfIWFfueIzlFtlkcd4vPopyX22e45S0Ehlar6TMAqVxoLk2ovDOW4i6VDd/IRYk7oi1V85sBGYLJ+DKKxY/1uoWZ3yDpABPiNuMyT7vPSCnHvkYTIxQaS5CJOFD4rNRjQfnA+vTZVp2rLfP8DBLFVXLzk8edm9QpIX+C9vFw3T7ZFSJHFqzLVxRpGCJ37mMlQcwbERjQJXSGcHiCf1EFLGIPqYwf/k8WMywEgtxvUk1TxFw9cERiz8nBaBYkt4p5m0lss6M2miMtVJtpuT6avTYmupzqyIVGm4sS2fw2acTefWFM6XEbrP++otQNVgMiyaNHOSJnYoZLUJMMqxqMgKV6XvmTMYVeZgRiM6KsdptYJvRA6ENIhNjPz81w5haY2w5g4bx/pqZrkm01pnSavd2vX27hJSMn8i7U4TYzn67ok+1IW1hAzD5BnLHtYH95HD8UWTQgLFD3nEDlplYdg1Qqovg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.

