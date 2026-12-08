Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFB15606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud/HVMtS
Received: by kanga.kvack.org (Postfix)
	id ED2C06B05B0; Tue,  8 Dec 2026 11:27:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5D046B05B1; Tue,  8 Dec 2026 11:27:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFCF16B05B2; Tue,  8 Dec 2026 11:27:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D3596B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:27:24 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2D49A40135
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:27:24 +0000 (UTC)
X-FDA: 85521346008.05.D194229
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4D72D40003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:27:22 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Ud/HVMtS";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.222.52 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796747242;
	b=baiit5NM12/HhVH3v+guBo1DmjFmc9PsrQm4TfMJ2lz1OEHG9M6tpXk0NkvQQdveQTMZoj
	YkCh2JwETDe7NiSjzb4e4ChRN9L93zeU0TWFkYDRlAHC77/CuqfuEh9/1N3vNApaC2bxZG
	pWYMwwGCBTfrf14ZTWzR5znM8DGlQNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796747242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
	b=KCDpznMcmad9C0PYD5adVxe0cvltbEG4psQfSYFMgpz5dHicIBgjKo1jT5ClmOVWTfNSUB
	dfU80XVZaTLhKTjpR4ByzEUA91IjfL7ujzz24LgmJiRyV1ogQvCoeq24zVnwQCWKttPFXS
	1LYKZab+723IhiagH3abfPxpYQ2tDnU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Ud/HVMtS";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.222.52 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99ac154431bso801698241.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747241; x=1797352041; darn=kvack.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=Ud/HVMtSobwNC+5y4H3U7dK1F0QXNamhno4btATr/x1EuRfD7mZbWz0W6QfBwLQt25
         OyUlg46gdI2KlbS8D+7kDcefDeKNLgtSv2l40nSD2nQOBFy9Ddd+HmLX9wBjrG467ydd
         j9ymO2pnC69kvm1VJ4u2+CYeqQjcaC/W0dxbjllADzIccEFLKp/rpjnTfaOTcIi8K7cG
         sw2mOtBvi42tFV2TuFBnrS+NhWdOxP9be2IQlIHqM/OHJkCbNNaLgAzvVZicuDcGdvt7
         m0ujMD0oXx9GxzCWJg3AJHg45M8CkEQ2VtKTOjmWOLBqjBsHctMpYkwokg0XXZtggLLV
         R8qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747241; x=1797352041;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=s6yycztUi7COg66nJb/j4AAZoOFJMjoo2V4s/2aAxQQZCEgO9XTsdRgCECEiX7CEng
         RrGu+XNkyXTCDtyo9RKFI9Ke/gioNuvfX0MtAi6pURiFlqjjP2FlDSY5Nr6cpMq9hcxC
         BV3Xrcv32HjUOgoplaWLQJMkdLT2cVpO/m+mRQ+EJwlB50kZkl29WlN6g9Ic/dOcaHTN
         hiT+zy0QVjHJCw5zQ1FjAn3yhz4vgc8oB3PbjBErXn277dLaztI57qZWQykCqHLcuJPV
         V2Y/ldysR4WqhUjxJpmth8XosTnZvC/71yQ1D4VWxA92YbC52aGfCHosPqK8QCSJ9Q+L
         WedQ==
X-Forwarded-Encrypted: i=1; AL+hErE84iZD8W8RN1wakd/2bZqLLPWJ4TP2pOpAtPRNH8OftLx+NF43ydbt79dgVUZBZjXiDqVpoZYFyA==@kvack.org
X-Gm-Message-State: AB4q+uHDRjAOijbhqyLmy+pdT3l1vwZXHGDDGdsOpcJ2k2CXrrYzEmFS
	Bx4zAy9pYYGM2EYg6gLP8Pba1kDRfbg2lm+QT+HTjzTvV7TljOLMtZAV
X-Gm-Gg: AZFdTZf9q3pZrt8HLJpSeVOzbTXvEunPJJ5UIb4y0uT0KfbjFoUrHufSBQjTJfIBZTu
	dVqEmThE7WukZKdEr59gijmzfhAD1uyRmx2/aG3uVKwdpfE6nbV9XMIHTb8kkAQ3C6Mu9ggprlD
	N4wORU1WpwCX3VmDtcYz6yeNtF6tymH1cf+82aHx//tgBYvFlmEMOJPPAioHDS+iog4bgTMnmIK
	k5WPqhip+YIKT5JFSKXGMf8mFzUbRTm92lKJEAtFnZuvp4CG2R5YsCV21o4tmCzLdIUvE9MsE+2
	+hd1BsuAh9xeuIJyi0ZsfQ/KZPUxOYTcGponjWHOZ5v+dJhkKh4MZc9tJoWmYEeelub+UrAmlg7
	DZB71Vd0+V84N0kN/O1ABOAwXJh0vbF7/l/y6bFTCkXOV9c4aL8xDLbS4u8ZnisZ76dOMZy7SuX
	voLHKz6xpNHkH32lHeaCuVQlcaJTJopbmh/o2IDLaM6s3j2C5UxEF9x0cYkcT3hgGu4z4VTgyFr
	9fxV/da/LjiCuErobSWO1SSpyU7Qq1Tvk+Jil41fMCUCTftKBsSflfW85c49LQdA8LPcHkZBtdU
	+J9mDZxVjw6+ElWaJRBUKXBvu9HwEQEc5ZxrOzXycBAxyU1dhFmtmVcKCU2vVG0/jJ14lH3pfJ8
	62xh56Mq5U9Ec8tDhxhtTPCwP9gTpBFOFn1ftDi1xsNtxsk4+hzD8KFK7tA==
X-Received: by 2002:a05:6122:6b08:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f03994665bmr6469933e0c.11.1796747240863;
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm6655979241.8.2026.12.08.08.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:27:18 -0800
Message-Id: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Jarkko Sakkinen"
 <jarkko@kernel.org>, <fsdevel@vger.kernel.org>
Cc: <bpf@vger.kernel.org>, <containers@lists.linux.dev>,
 <linux-api@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-security-module@vger.kernel.org>, "Aleksa Sarai"
 <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>,
 "Arnd Bergmann" <arnd@arndb.de>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>,
 "Christian Brauner" <brauner@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Georgia Garcia"
 <georgia.garcia@canonical.com>, "Giuseppe Scrivano"
 <giuseppe@scrivano.org>, =?utf-8?q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James Morris"
 <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jeff Layton" <jlayton@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "John Johansen" <john.johansen@canonical.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>,
 "Juri Lelli" <juri.lelli@redhat.com>, "Kees Cook" <kees@kernel.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "KP Singh" <kpsingh@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart Poettering"
 <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Matt Bobrowski" <matt@bobrowski.net>, "Mel Gorman"
 <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, "Mike Rapoport"
 <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov"
 <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel Tikhomirov"
 <ptikhomirov@virtuozzo.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Serge E. Hallyn"
 <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Valentin Schneider" <vschneid@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Zygmunt Krynicki"
 <zygmunt.krynicki@canonical.com>
X-Mailer: aerc 0.22.0
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4D72D40003
X-Stat-Signature: du7ywrt8xq8dw55qt49ccp44yxj8ankd
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796747242-939290
X-HE-Meta: U2FsdGVkX18GVOwOAR2UtPu2kk8b2KU1XcSN5Jn8U2AXxiA9KagK+tUiaHrrx9dm+T7OGuEhghS6QgFCUJAfxPCEafze3fxJm5dU0FJr9YHdODKy35AFU01+L1rlcRL8cXi7PLmBvgZhiJUc5r0i2LqEMVNmVnK5IErA5h1WJSiJESr3EGggDHG15fUDzsaLxZpmcrUDfNpVZMHYHK67xymGG8xTBnIFbfrVWvVyknU8aT3lqmL5y4LVHwtpSl5+tg46SU5kIPzmBhhU19apPc+ux4Jd5N7oxAbrO1IFj9aNGXgZuKy9CV55jkkQJnEArT03dx0OpgMSu4n8AF/1C91Snu0AP5bMSfumVAlGkRBkhx/uRrn9SKGkE83robyVGvkdHT3ykydBp13kgacIROQkuKrdYnl9OBzfUP1hG6FMz/K+xBjstseI0/haTMPY1NsKq4sue1HVsRbkC9IMOC817CJ6SpLkmhFeMDIIrDrY4fPSD9wIVa3fmA2dCo2oQ90zApFlgtsz17mYwLUuY3Tu7bL/LKSyH9zbypfO/BcblHsHw11dRCjjv9WfMFUf2Jl5zBm6HBzeW6ADVlFBRzEhCDQURKhut0Xr+mIZoWzHn5a0mO24Dp1yOsTVCMRitf0XTEzl/l1P1MjGivn794/yqlTY4EN7isCz8btzOBa+9g6J6WrFPJFRnea4m3WoKsJ+/ueG1gxL26ARBU3ISFAVPZYmXgz0w+tDx2eAaXOUBqEy0Ca6n5wEYZm6yuVWGP+098uVTZ6pyeEu8pgb9D2P1rK24tZYbCCPOo3vpWc5qymCeqVn6DbUDpWzOp/O/vC54ZYMW8xueCebXt5TOygplNQCTYdqtvShyWfFc7igH1f1jurqntbFtf5bUj7Eyw/Y67jZH0vZYh4EsmLZjO9dAyP5yNyqxcwZRYbAOR5IiceC+udpjN06SK53fLEfUEEI+3QNQ42fP7Vd/+J
 az2Q0S5Q
 HZnOyupQWMUlX+I2wjaOdHHZ6tsgRIuA0MdmdLvubo6DOMEQyoFWjxVkULzwhjDpzyWECwfubj5B/VQlxWNsaxvbIYj0zvmZqNFisYG3Fnq2EwhMDEntERtKVa/9LSovGxFPF2o5o3knbScYyOTs8MUQZJtpgKu4v67hBaneQxogZwpeb1vk15geHR7VH6gLYBXzSYncuO7XGWnE4yxcEOrhtPYDfSDs8Sh8ZTEY9CKRCUwepc0ZCs/u3qSOyuU1yK8TBb19wbEuZOLPCWRFZUwFDOvp3HmYbmuDVefH5E62NQJ2pKofUuK/seI1xbdItoN9yazW8lLHJcstpV2VkCw97iiuQ+FqbYs//fWwCGhdAGlMqCMOJxr89aoUEw2UrsIS1RgjjVuK7Cy6OvRCQVjupNFDTUvePk4DHVgTrd2Imxssj126uuvhZwoEjvX8DBib/yqMlp41AwsSAr4TfyXJ6GszPNBHBsYV3hRqOsxMYoehVtnBqc26FgEq24iQCl3GaJHXhHzxBrlsvzSq8YW9S4ZslTVcX2/fE3IU5mPdp00iLfC2L6Xp4bmsFK/kAS/84sEBRhhkxKe2BRCTNYtC53xczvvtC55OT3yQRTCt16NWjj/W12zRnOLPxypzYzkr4+64hXQgCor5kV6GJLsvIXB70xY/X2Y7xCG75EiT7EgiteRwQRJEh7K4JwOVzepfAEV5Ha6VpPyawEHqo9mfHafh+mfr1vWphsyTUGiEE7uu9lpAJhoBtBYxoFk2eObPDQk8KQETLvsM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
>> This is an outcome of my own analysis, which I'm quite happy about after
>> all this, as I could understand the role of Cells finaly, and harmonize
>> the architecture accordingly. My personal take is that the sum is better
>> than its parts.
>>=20
>> This is a pretty good ending for this season. I think, despite the mayhe=
m,
>> it was good that I took this to the end up to this point. I would never
>> have been able to understand Cells as well as I do now, and get is
>> value, if I had not gone through the rabbit hole. I'll just leave it
>> there.
>>=20
>> Hope this provides some insight, regardless of standing point on this
>> matter. The definition of Cells can be freely corrected as I just wrote
>> down my informal understanding of it.
>>=20
>> Thank you.
>
> I think you now sent 5 revisions since a human last replied.
>
> Please stop sending new revisions until you received some proper feedback=
 on the
> approach from relevant maintainers.

+1

Jarkko,
pls stop cc-ing me or bpf mailing list for all future reposts.
None of it is relevant to bpf.

