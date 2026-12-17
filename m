Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CEE9606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fu+HKlK5
Received: by kanga.kvack.org (Postfix)
	id 4BEA66B05D4; Thu, 17 Dec 2026 15:00:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46FD26B060B; Thu, 17 Dec 2026 15:00:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35D936B060C; Thu, 17 Dec 2026 15:00:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BED876B05D4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:00:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 59D87803B0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:00:31 +0000 (UTC)
X-FDA: 85554542262.24.38447ED
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4EEF3140019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:00:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fu+HKlK5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of bgardon@google.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797537629;
	b=6uMFG/BC3YOcBRA5zmdbFuHd8fMlFzFy8hXZ9xeNYCM1g44RdtruvZMNzqsGt+W+L35Ifz
	9vR0ihMZ27qmMC2V/aWZWxlZ9mfInjCGH6okrk7/XHGdwe04ny6id0+oC2G7+ChcGQtu9s
	BrmDf3MQbtwbCQkvf22VT3XCrijnVaw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797537629;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
	b=XIIxDmwDeRKiiHJTzN36XOQQqDr+l0fZPAjCeXlqjKePdnT31J/MZVAtLndp3dWu9qdZER
	5mIy6aBR6aYG4UqDq518z+UZqBdquloyTx4lQZP6hvOmto4FtgAnH3AksJV1KVXwGZvv7S
	ktt6BT9ZBY/tygQ9J+g93IBPc1bLS6o=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fu+HKlK5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of bgardon@google.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so9568515e9.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537627; cv=none;
        d=google.com; s=arc-20260327;
        b=Buk5ebCCCYrCMS9wLjHUKRW8Mzdgnc9XUGI+hgqE8QbPeT6D0by7BDQ/LiMFSWv6jT
         MSg8wgV94qJhrRjZo9P0e+9SEIf0aN6EkJFx+7QON0/NrZanVv1WeRvnjOmDTyTMbL+g
         oi9X3AkLoGttVtSvwB4goH8IAZEYibWWweLTWZCG6BII4IfyXbvsBHm+gSRMZLxaS7pY
         qDAOFpvgryeOsESa4Ys5Q8gfFQVELk6E6pp7F9SokvapFUZ+6hpoO8Zxahq6FhEBctxO
         Rt2oUoYltrdGE+FZc8ijgwUxLR05H/o94UVejMjZIijr7W1hTMs6FLC77o5P1FKM268e
         CDMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        fh=ghK1iG4HZ+/opBQO6o+BA1aB3sYPlPWgwsKZ9/8PtZ8=;
        b=TP0TxOXwMOJrPqytLuZNtnwhd1aG80C5125WJSXy7COj8TVinKQyDYit7kwTLTm7kF
         eqna4BPKyPOSR2GOe0Bq0FIpBMYJ3oupKWtCf8gOfXBhAMaC7YQB9KCJ0jDOH61LcWpW
         nBrHYGY1PQ1z8i8d3L3YjXakHC63CcTc42icw1iPoig5h0wykvYv8LsPbjFfAo37nvE2
         kkFnZMRi53fe111ipj5L3Vo0CTJKt4Qa157TtBypquv3MyxGSTbGLmd2pf1yZ8TG5lQH
         oP51EkcPfYJZbiE38MQ0wJYXBMhc0HPyHcU6jxrj2Bg4X8Pn0PWl5ANE20ogSJU/C8c/
         Hqzg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797537627; x=1798142427; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        b=fu+HKlK5oghv5VOhPc+S6SUSxKWg5N8nyjAahOLMIwJjc9o0QXA/M5aAlePY+fG+OR
         q7gz8x11H9vNN0VgHnR/n7BQy9EQu4vzASYgw82f01sqT0f2cwX2YNBTM7BNWyZ3Abnb
         mk4XiFHVLvLvJ8yMdrYBotb+Kt8CIcMVz4iQW/DWb4I3Gv5bd6KDXrTG174yBYbaxTuK
         dkyMJRnIY8NOlBCXi9x5GSVNRWN/bJVoU+3p3n0awtjEvB9cFLMlkPxeUJf8LN0rc9mx
         o1YIE2LvSb3oFWSobVSHrdIOWq2hpMNtxUP2+i3QKGKUJyMfaMGBzmpW563UEy7Cjba2
         IBZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537627; x=1798142427;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn1LaH3iUX5cSArJqTahToioe8n6gtMrzjgX7w4ngvY=;
        b=hAwXf5wIlpIbqVlMyqrQgp935FPwhjTGNs6vBrO+v3SxwNy7rtozYaJunC4wtZ+K47
         8CvAdm9m0eSW5BqiJ/i5fVp3b2sSqHrqvEy2ZFQ9yZVT89dtjjmDgpVwpe2SNs/+Bqv/
         v241Nqqr9rbra8hKhkn4mPEJfnud5SSvLvkKgrgMoSHIYTTbWnDOMHgQS9Y0v+EeOEZw
         7NbzIWz7Vg4a6BiuESemrMCGI+x1dCXYvoRdtvTfFcJUJtZlcragjDuu3ZH5uu/uL/kv
         K/oOIaAY6+B9y1BxYYq2yboVAPYESLCvyv6GDkK6IszVC7/TU8fQHosoNd3VLZWTIGx4
         k9Sw==
X-Forwarded-Encrypted: i=1; AL+hErHf2/tXDZElnHJKcoie6QtNLkm9vZMui1j6Cw6+weOXbMuiqoYhEKhXM58tdIpSJ/SMn44U07ysCQ==@kvack.org
X-Gm-Message-State: AB4q+uEwYLzM5mXiZNbcV55Hegc26pCxnogjdeUyxuG36P4eM3nqLLpb
	bHF6siHXIhzTRm8oGKQYjla0jOEQY9bKWPHOdsbxSXOhaq5a9JVFs2G5yfNR0tlEh9Rv9RI895C
	LjM0i2VFC6EOqyqfbt6qVQAT9K8XIBGgvt+5A7Lqu
X-Gm-Gg: AZFdTZczkePzfUJFmzbE1I9p9Sx0RBp4VEmmeFnX8savl5VqG3TM2gumREYNNemA7VZ
	xcXl5xEJ0CcI7nFFNN5XdV4i+6if/85JDm8MEGNLH0ByeBwR08GtEk6ZxOLcyI3S/obBeCYwEDq
	xaFC4CQNFWQqkNtXgIglI7jzYSsaSoMvZGSWkac3RFurS+GFlctgmYaI1o49IVJILbBxldNazGb
	YRq80XNXHbNKH0yjriQ1FjGXGe6fBLOm7EZBNSlDEa4WQgB8obwzPoZFKakr5O1LNZqf9eLjr7l
	Ayi4mPnn14q6bD1aiqKL9PHjGDYqsDGXLEZTquoR/M6xlJMdId0m1JSa5w3yYCz5x6toQe6SDU8
	KG6ol+EBYdZUyLQ0w9Ge0G7sStCi8lENY5pLB1BnzsW/Ptq8KkzGUhzxgA1s=
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id
 5b1f17b1804b1-4bd9e0baff6mr52829835e9.16.1797537625945; Thu, 17 Dec 2026
 12:00:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
In-Reply-To: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 17 Dec 2026 12:00:14 -0800
X-Gm-Features: Aa3M54rmRdOFR4LJY8g6ba77bSOHV005tFvbe_Sqw6l6hB2y5eqIw9bW6uSI2eQ
Message-ID: <CANgfPd-H75hZjdhfmkE_esbfrRxRYdCQQ13KM3Lkt4tkt+1gaQ@mail.gmail.com>
Subject: Re: [RFC] bpf, mm: Prefer expendable batch jobs within a memcg OOM domain
To: Lian Wang <lianux.mm@gmail.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, Chris Down <chris@chrisdown.name>, 
	Alexei Starovoitov <ast@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kpyxn4d5wt6keqo5jpubbakpjk7yr1i8
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4EEF3140019
X-HE-Tag: 1797537629-880832
X-HE-Meta: U2FsdGVkX18sR8OtTv3OYRFemPomIRLtpVdFNseLmS4rIRHMORDJfS3UBgCNnfjP3QdOzwC0Lg/5/oZthrftiEI1VAjIfcCMRKAhzI3GwIsSR852AqiXZ7yCHDm3HRiJn3rHX0s5z5yRObijQ9nvzqGnzdE0e0Yvpi17YtoQfnOJw21VqUv8/MT4ep0JjXAVZzqeEkDe+jOPoAJJTkaCtZRzVePQ3SCo0dDfYF+lzffOYo2FbZNXVlDXj5mjpK7ow0GAUxCbRpg3aes4qZowvzu0ZnyCgc++I0JzQwRNO+Vu1cP9YtiyNEr+VH21lGgzeC7t3KwlT+kyikfOW70QqiEOtCdh5BmeRbwguCwvltsTDT3qgSXAKVRwPl+NAazCSI7p1xL3R/6AaQ1Do4kct5sX2EXbdj4HpGy/mtzhPvRtCOTayGGDg6zJ8JwzFJIZ1hKXBAmuYG0RDngmDzO7Gf+lEk9vDIZZPDg0X3eVnYjGJ1xPs1mYzmDWoCD7cthOmVkVORh02ZChjLZZOigFs7jEyKBhL4wkB71/n26XzotPauqnaMBGWE9lh2nlhQMTeF+BexoGHODT0r/c8MC6ngUO/0iN33AX5uulKaeFyxZPOtO2n2rlWAz2jvYk6HsIc0xKYMxoQ7Wnb0xoIRtKORTgz3K/pcLRBfMPws2O0UlKoCfdbQvMD2gRKhZM00TgInWWjqaLQFdZ8tBt79OicXxFv4j8wJPOjX2WA+owZB6Nb/MZQt4I8rrukg8z6GUTZSJTDgH6FxfMhtj9Qz2UXvz514mKLsnSnyqKXOLqr1nFu8dmQSSb5xVFU3IbTnM03uGdJaqk9fXrri0/rBNv6UK/WsGYXb7bINNo03aNT6kByHZc3TzKq76Ozn219kJG9lCaOae9Dsxh5jBlm1TWlpcGku64SnR0iiWgC4MZN38W5LsDQfzYDnUzKXyOv5F8ijNqQvVdCteT6Hj0u8B
 ssOwrGjy
 yYQuLarvAphj6O30mP8ix6o0tTywgcnsh1EYTZJQaveAvjV+QXA2Fsm3CDK2xJQ5i1ucU2bh/IhnF62C48t4pmx79x2HViPjKbXZoTmLsZEzb5oPsDzrJ/bWzAWNlerliaUgpZZQtzC49HVBymUcAJ9PfWFz3ae9l23xQ5ZC38tgsU6KRuB0AzUvnGnOqqGY/l0jBgJZqFdQjxxD4dfA8DYBzcAyfTQ433aoB1IvGLtZY5HoYHknZhprk0HLkSXln9G5CR4vCkLYPKj0PNBY3xJY/AfuevUQSkIbDvkOJlev42wRwyyROuZeVJnP12FRFdJ47jh+OCEFsGSCUZJm3yuWkk89NnsqtE/VKo+r2VV4waPwITlXB3YcVAxPHtwMI5zSFl9H9/Pm0OaBkye+BJN0ms7Ji7JlknFECXviXCGONlQowbJOY4wBPFZz+OGuTlYYr0LDBDMWXYEsSBubBRPGWTpqSvwzIddMVtR/HFfWk8BJHX1FdB7MI2CVDCxTlVlATytl3lKgjLQ1oDP4QZjO2Qsey65NJKNU/udxOVSxTXBkvFvtCGVJ1Hg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:59=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> Hi Ben, Roman,
>
> Would a policy example that prefers restartable batch jobs be useful
> alongside the reactive OOM policy in v5 [1]?
>
> Consider three leaves under a shared memory.max limit. A runs a
> latency-sensitive service, B an ordinary job and C a batch job we
> can restart cheaply. With A marked AVOID, B and C still compete on
> reclaim activity and usage. Marking B AVOID too puts it on a par
> with A. I'd like to express that C should go first while keeping B
> ahead of A if more memory is needed.

In the next version of the series, we'll support a scalar priority on
the OOM_SCORE_ADJUST scale, into which OMIT and AVOID are translated.
That will provide the functionality you're describing.
I'm just polishing the series and running it through Sashiko again.
Hope to send it out before the end of the week.

[...]

> WITH_DEAD is a separate local change following ff056011e9f7
> ("mm: memcontrol: don't lose track of exiting OOM victims"). I
> allowed CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD in the BPF
> iterator and used it only in mem_cgroup_has_oom_target(). The
> candidate walks still use CSS_TASK_ITER_PROCS.

I made a similar change in the next version of the series.

