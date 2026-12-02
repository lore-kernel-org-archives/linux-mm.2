Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 497BE606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTGRtorN
Received: by kanga.kvack.org (Postfix)
	id 72BBE6B05F6; Tue,  1 Dec 2026 23:11:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DC7F6B0606; Tue,  1 Dec 2026 23:11:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CB4C6B0607; Tue,  1 Dec 2026 23:11:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E1AE56B05F6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:11:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6F6EC1401AE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:11:51 +0000 (UTC)
X-FDA: 85497719622.07.1499646
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf10.hostedemail.com (Postfix) with ESMTP id 98F58C0013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:11:49 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WTGRtorN;
	spf=pass (imf10.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796184709;
	b=PhitVybYX9xrh1JwV7BuQTlcsud0nnpesMoyvOiBK12IX3c6KB0a/Yd2zDjVb3YSOiSsKo
	8GCIZAfv5iyM5X6oInz5DODWIflOpIH3bk64R9zbCdjI6S22A2+y+lIikGjtVtnjwafj69
	mnPs5HLj1C+OFRMUcuzJIWTIqfOEUJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796184709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
	b=R1TckeIzeljD0Zz9UJavP5L5xAn2PagrKLbknE3UbZJuBAd29iSfM5FmqsaY1ct8MlvxvM
	VPZSGST6PxiWkqJYRBlPUnnZG1Mbtp8NHwk809M8xmbnlB0uGvAoiegZAJXBWHRcNu2Mc8
	61p35Bb4w7m4hIcAZ2o+Phsg5UaFCeU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WTGRtorN;
	spf=pass (imf10.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413997581so8597228a91.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184708; x=1796789508; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=WTGRtorNDPf92TO82zXZidQhZSi6zIffJyu3IYnv7Trfccenu9zCawpvV3ofJYEW54
         MldPBxtQJ6Dz1HEtFW4508bZjFXL04PCOGsxA+dQB4D0Py8GAduggUqyIV5O+RbseCh7
         4Y0tlRgEPLgrFCvRJ5Sze1eEqZbkpgA4XdbVx9wEc8CQGpUcSKLVQ/nx9uiiuOWb3VQV
         5J/bD8G/0zrHwtVB3HsXOhENQX1KeudH2+H6RIp05zNdLphpaAynNTCx+2OmsrqGXm69
         Fb+zHsXXr4MZkmQ/z19Lic0DXznA52Kc1urTx0Q7QbNd5rY0LZZnHF7fQwNxUTpVAkkN
         +Edg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184708; x=1796789508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=kqVe8TH1koNXqGE7QIO/Wx3ggY31rkkmLPMJRFjbnSx3VITf8yxH3XV2rrJsdkI6Ah
         1bxLCG3yJm91/bWVLM86iPFBxucKh7LYPSjM7Ax1yrJ3K3KQ3yDChPojLlYj7Tdddayk
         wrpMFnH6RhbaSg4OB3poL4/M1zwKHPgyO/Xw8wkwndj1GcHghtuKS7+LlFUDXZseCWpT
         ncM/wAgXTFzyS3B/4kXrsL5LNk5aq7+WlE8MS5GQcp9ReacztClN4aGlCJXFR2Vtygai
         23X2lPM01v6QXjFMcOKjQiO18holpDhEaa1GWOI/aatuzGX/EgcO58kkn6SLfFb1fKZO
         DSMA==
X-Forwarded-Encrypted: i=1; AL+hErGxI82WNQx5nuDUP9+g1iUZJbYPvzkoeDilfsJZhs9OolJOvb1fk5rN2zscVZW7B15pXJq2J4MMlQ==@kvack.org
X-Gm-Message-State: APuU4Z9D1TNy6Yciy4abDRN9MzgYxvo62HHgc6rYhWb1IcIwe6h2+tHA
	gLXdqLZ8ynCSGfE0fv23BZTRyx373YoBBZatC191deoNB9qtZI+E72MY
X-Gm-Gg: AZFdTZeCGnWbqbUml84A/6binKnMpRQUu6TOHLyPVTa8Ktnhq0R6bSWK60va4Ukjunc
	o8jzPqGeNHXRVZUrlXwFkhQkBSCghHuk20/R1Uid6iuURs4wxkhNdF8YvqV2X/NA+w/Z8PUtLf1
	cRs96AHaVOsVAUVSeVas5LuGklKJGNLCP93xw19FSCdwcpnq26q2AeoAvOcRdrKnKGktw2rrKbF
	UgzU1c5jYRtvp7Q1a5Ga33UdRDeHqf7KOB+Bh0Urf1W1LQO+lNu470CfrOvBatAALx18lNvCXI2
	Ki0QHHdK+e/OhOgEMO0lXKCU6ow6aAjzfsokRHmvcPisxN/3W5fVWvmBZDYUmvC/bZRx/aQo5/g
	6uRNYvetKtHcSYXhYV8JbH1lC4qmVSXAXNg6bt/WhqEvNq86z4mKsyTStPU9qp4jjqC+RI/STn+
	ouAvCjv6J9ipipyZZ8mQGwRJ+ClvXfyUX9B6EqYz3DDJ9betPlgFA61mDe2Cocnn9Ypfs9ShOAg
	LxdayoonFdajxKMpYpUcn9MK3ZZ79gGy9dHziaPRBEvHodJjCGNIVxLAcs8tQx6aDieXXUyX7sj
	7toP+tJd4JSRqHqjJOY4Bxeu9t54dUqJ82gALH6rmUtu5PkInu3NbmbFQiQePMOw+NVnpSzIsn8
	ug6NUICj+y5sQAC566jlfwhAGzS/GWYDwsYo=
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b41c908fa4mr35229585a91.20.1796184708248;
        Tue, 01 Dec 2026 20:11:48 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm44743103a91.10.2026.12.01.20.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:11:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:11:47 +0000
Message-Id: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
Cc: "Harry Yoo" <harry@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Peter Zijlstra" <peterz@infradead.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Amery Hung" <ameryhung@gmail.com>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>,
 "Swaraj Gaikwad" <swarajgaikwad1925@gmail.com>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Karl Mehltretter" <kmehltretter@gmail.com>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Vlastimil Babka" <vbabka@kernel.org>
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 98F58C0013
X-Stat-Signature: fd9e74enm5x5bymd6mcb8ga7swcwmnfr
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796184709-683677
X-HE-Meta: U2FsdGVkX1/hkbuV1YJsjOl2DQYSPPVlaLSMcL+CYojiyO/UtKo0RTEn7lB0SxY1gyYfhKthpeXxny8lAUSgYBv26+npP4z7qp7j+60MZaEEl98h7Lf1HWAFOSmFOtaO3wYBojVpPc90RlwIAgtpGJZs/YAjOl+nVM13Dv1XMAhSBGp8jGggL7JgxNeMiEQfdrKv7QFs4JRglrExbUpv4LRFAo/n49F4jZ2NuwDIClTKR8fAQD7dEwJilv2GMUvtswUCsqNlQn9RTtlf86Abtaq+/Z1uFLg5f3t66ur8Ry1GKsb4AfyDsiCMx5LHscCjdsjb94p0Rn8nZqlGMNczBwyuQWaa3IeEuE0PiI7jxPPPcKfBCNbqUialuLc3J7Z7Tjdwea63NW1BQnpr5f1hO1wIdR7zZahjeGNVkBShDPynEqvFH68bRqwSOwhier7o8Pws3DaYG6qKLffHzFTAvjzSrP9ZX6UVL/SUkwg4V1bki8w8C1vPy8M5eHz9sx5KvUzSFL4It1ujsilp/tDEMEXT15vTdBqfKpjOMkJRrP2v7z3EgNsPedgzBXCJJoR/7TPgm7notevj72wsXETSN3YNHHJtGTldXewYoDEWTWBARTt5OaYeiJHWHI/sBC5mjRscxjmGcBlayg8AVbSVHOTsDPpuErkgTty0P4DaBzehvhxY73HQakqbtdnBIDLGlzKAvGnW1LF9r+UV4MGdAKC8f1RZ/pnWOTct3A2AzVKX/T0GhNURmDQvVBJF21YyhqBW4CrSx4+fNsrj2xuiCXvYZy1Ueh79QNBNLlw/TiK1rzvQha3nDVKs720GViVluTti+sK6mQbqNt2eRT7JcbKhtXomv8KMS7HOp0+ShrIE0LCOihwBwBm6CsmjxgaYfbYoLI21Av5mIoQchmhnJtyMvzKbVU7jZPEbmN0UFDoCCJKwRza8viIn52zcF+tA7bdj3rTJswz4wK31mrJ
 x8MzB6OQ
 Jojfph5cDXUH7pkw+4LIlLPUikRLrX/cd/F417CJpWIel+X5ZjZdLMHlEaOLgEF5fd9sXrHoU8ILaXW6qBov17gMgbX8ftNn4+VaR9ACGXBBHrnvqGqnl4hU5yL//soEqRAkQ/jAOB/42A9t2fbqPQPGPUVBklD8zFz39tDitbOUHaXXAhFyK8w1bWpFlDfn4P66veklMAkBqmKqGZDZV1lQJJzpa9vT9Xr3NN4Ic/hB0ZkgLqD+pUMIBBFGCqQELuZeostL5g2YoHyhypzbm7dniDd7Lpl7tMqRrIaHNndm2Kz1VNp7ESaWI9z2Jlm+qwFahui3FzEL7WH2WcKu1/kW0ZcC2ui0Ub12BywTmnbqOTtIGIDZeIObdnllkHET5FqAZuERhuR9AGNsQGLz7oysSg4Q2n5/BFqOqTqESiRhfK+zNZFDiw5K9ITxJWAKXQHnov4MdOzZUtyF4eza1QfGFG3WH8LJuMFaf0MyxFAHHpvpEoPe/XX+0AViEdI8KMqsdErzngxP5UOqIAgRnwH3trW1Q5uuRoKEFbodQPbzWGVVRoIW8/Tp6WC4PeJpcug2AgxxDbWU1shjZXbVYE2KtlC2ueZgEgZJ5a2SmjP4Q0d6DdYoPzq+yQ7ewk9KGGz9ybCaG/UDA+lTAHUp+E5rrWFbOqn4av5t1toVrWEZJC7MvEu428TTkjNwmrYkdJvlzxlC2r2LY8mCTAhOE3w8dG6DjSN3EnoLoMmDasWKfUL+po32+NmmzcCb+gMknfn8ztE+i2DhwKCvFY4HcoZrWE2Omx8NB1xogbTCcNJfWaHCV5oHS703T2KHHGigiN3dtV9ysgWXbmZ67pl1Zyq0Wnu/vlm409YS61A1puQWEu+SM8S1SE2BpK7GQHSQ7fvi4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> locks. This is deliberately a conservative RT-only guard rather than an
> attempt to classify tracepoint contexts; non-RT is unchanged.

It's not. Patch 1 adds new failures on !RT.

>  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

No.
Pls do not send stuff straight out of LLM that you don't understand.

pw-bot: cr


