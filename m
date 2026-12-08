Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8F89606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XE4GWkF3
Received: by kanga.kvack.org (Postfix)
	id A109B6B05B1; Tue,  8 Dec 2026 12:34:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E8616B05B2; Tue,  8 Dec 2026 12:34:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FE496B05B3; Tue,  8 Dec 2026 12:34:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 24D636B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:34:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9AD0DA0111
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:34:02 +0000 (UTC)
X-FDA: 85521513924.12.296DB34
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf26.hostedemail.com (Postfix) with ESMTP id 93571140014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:34:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XE4GWkF3;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of bgardon@google.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796751240;
	b=7QWDyYn6sptZHKazHranhri+7RaJI4S9w7nehwuz1qMB3F2DJQdDNNG0k/M0a/Z+NzuP45
	RrRBUuyiblywWucE7OkRcHg+TsbbOn/KFt4wyKE3YV23iyAz45wqMUt2+5WjjHRDQK606u
	tWmdV8qdw0q1LVr3THr4zBc5WcROyfg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796751240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
	b=sc15ssuHI4CS/BAr1oLdyIZZlfxxHFuPDoixrSkZfke10Bjf9tO+UrgQCok+pHVO/aN45x
	UQdiUo2Zd6apoimKYYHGNPV0b1PXRDpH70PhjfjovCXoUJ2pMmhYJyfJUF6lOuKOTpkHVL
	/r4jn2IoHt9VD0/pEVcFIkgnaCdUj/A=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XE4GWkF3;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of bgardon@google.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so77391f8f.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:34:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751239; cv=none;
        d=google.com; s=arc-20260327;
        b=rJx5oOeHr9IdLBEEhGsXvJcL2gLL2FFWsccNDaPkCy65ZwScxrIzlXrkQnGh6YjwAL
         mlb+eYaVWK/NIDMnX0AN9Nczscz3nFtlllrcQzeI5FIYairDkHiY+7bhA+eGbiNgOW8e
         6dl+3UOHqIeuxDXWmRUM4IbsfeZ5hnZJMUSUBcgQGL5yGsPBCb9FqrcmPb/ByRRtC4GJ
         hm90afQ3fQVnJHb7ANzfAu0vlg3e7i9XGRbDCI3PTJzxo/VWfFGJKWGWZ5FKMIkYtjP0
         Jp5H+GO+fZfUXbU8yzH/wz0/xGmTQ4juplwap2HdWlKtUrm+fv1pVdtvKriMoBzYrQZp
         nV8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        fh=w7mcp9z6BNHsHOMqRydqVJiMu0NFdZbZqTKLMBMbnV4=;
        b=QtCCWG4bEimCljhyzW02kMsHy0wSdQ6JY0VYx2/5lmrvnTPi5PWtSFPHcDt2YwLkV9
         uH6fuDEJEWQ6a9pGCF0JIdWUJCg5jNMMynJ8/MPLxslaktVcP0/xXewp0jBwEThCu9ky
         fVjWEpcDutWnLDrTRrtCzkVKg4Vm/LNNkpPV93TAs06mVE2xn4hHypLiGA8EpzIwVFnt
         ALrCc/n7irEr/S6/Am8Bkr8rklfA3khrztBjx2EpY4aWYfKyvXuhqIaRRuzBUBGxOyK3
         W6wudXQOGipEf333ziTVo8jBN7U1wzyr9V8GXrWq/CuCxBIYtkQ68pqFsZ3uOsoz+Bvf
         Hc8g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751239; x=1797356039; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        b=XE4GWkF3gLk/xqJX11OnQ76mCEyBdUOyzEOaZKWKre7+2fdyekRjoUnYj4J/JjCiob
         QNBxRUyfCSaKhfE+tiWKk5iqTpV3QmboZkQkX983s9K9buAsV+o6Drblk5z+4rjEX4nQ
         4jahdSPTeh6IUNuMkiDDB9oh/Fe78fPTP9Ezg9koWp3skOqBBtdqUmF3hfFn3CBP73Sn
         hZEbVwSqYRlUxNLFJkGyhvNPXwQHl0znECn3E5U0dDoTPZcocZZHFsXsuc21y3WTfU3n
         MAhsEoiWr4/FeDsMbSheBHF6WylMoVBDZDE5o7AS4oMPND/hjzt4KIWcnpA8hb2zSifo
         9cqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751239; x=1797356039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luze2yDt8b0RK0RN0FcC0Rj0AiKjo7bLMU2z+EmI56g=;
        b=icg0qUXkKCnhIAQNwOWlkVtdsX5ExODKwtZfgrEZnvSArLi1j7enCdPxgB7dMk2bRv
         30xgBqqVrxetCR/kVcb1RCLJT+BXIm1RroClHo6t/WD3PjX05sokLSB6g83tPycIzNRy
         hrYzyuAXbfp9f5o+GNmtIuMvCjDIZ+YD0Q2K7Cu6KTnu25hicG0SXARywTqzM4UIhJHU
         9u5Rb0OVVXg4uqc13nL65FhJ7q7wUVnNDwDudtnXCtKZHGryMNNdJa0pDu5bSm65jt6X
         1rLDGeJYh7Z8SIfn8erd459gchLFdFev1IMetnTpuyWtN/VSL1NzfHWMr/BOT27IbH+x
         xeIw==
X-Forwarded-Encrypted: i=1; AL+hErE6f5FX6hTF4Jmel7OkdiYz9sG8TbJ/7dHxnOvNManXvshnFAqoxOfAHafjnI0Euy+1fejknqSPQg==@kvack.org
X-Gm-Message-State: AB4q+uHXMHAgpxbXZXW7cErr03i8z4Hu1rEfVrvFrkj7/PXvi0P9nqh8
	bLvahrEpOX4ej3bCpx8CT1+ofnZ2Lpix9RtdS3wYuIT153bVKl2NVJaMHF2KmLD+h1cUGfV0kAT
	h8xiT65ZQrjDz5oIWhjukt4o5FiZJiYrNXrFWSHsH
X-Gm-Gg: AZFdTZdhcUdDQGrdlxW192FBM0VQcWY3vgSFlRscLWA0hOE/EmeIkxiA4cj7bE78H1n
	Iz02UJV+cZwZyoax8jW6MHxQ6OTK5Ekl2aMQo5p98NGx0XgbL0o97AjRyHtPrpsYdsc19rOrs3L
	Fnyvopa9cmHlIkhSLgkIZO4hvLaqj2fxh3ghEzTVOJK6QWQCFqQ/QnvAUdlGPGB5/YRn7OfNa+f
	sNYK5eWSQ+Da+j0rXG/VJuIGUP/Oh4YC+ydnmtBb+gphm6xMJPJAyqRIO5CVU8VLyzmLXtpja6V
	6ciLBmNy4utvQb8I2/mo2RmsNB7AupWqQjPjwb8w1smsQxFEHDMfTXzxTujkZRyQRq3UxUtsxeA
	hm7S8+TNVlexDLRLug+oBsFEno4C5x5SzbYBl072RYLfhr1ApUQN3DFZnQtvSlTkxFNsF5pHxGH
	h3DR1m3Pvh5tVXVE0=
X-Received: by 2002:a05:6000:41d9:b0:48e:b62:d133 with SMTP id
 ffacd0b85a97d-4e03fc97f8emr215930f8f.5.1796751238791; Tue, 08 Dec 2026
 09:33:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
 <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com> <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
In-Reply-To: <CAD1ZK4bAKtbzHf48-DAYHSMB6so8nXb1YuwxpEw58ONLy66S7A@mail.gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Tue, 8 Dec 2026 09:33:47 -0800
X-Gm-Features: Aa3M54pKcp8wqGjKMRTuLQVDlnBxRrY5gXZcBNzVEQVICAXVgZOED7W8rpEC2Pc
Message-ID: <CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Lian Wang <lianux.mm@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 93571140014
X-Stat-Signature: 38g5mrdaihgputayxbz75p9zrjrhk6e5
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796751240-16155
X-HE-Meta: U2FsdGVkX19zFWvNdNFuYACnMi+snUDEdtMHw2Ec/6Ax3+xMPexTKnSKsg01wsteTPLYlPGXOJXWb54Bm3z4mswJf2H7BAScjsvuoMxxghX1L92Qc6fD5Brt39SYRKZlIJWWRlAST03smOAPC3AvWsZd1sK9UYvCvAYAceSucH6zeU5TIgueMglI/OM9lCj3YD/aGL45UuaLEd9bfy6bj8+LVc0GQcp66sT+TaOBF7bLfugqGKDJ2GaWrKwfvSkTnsnK/EA3HOFZVLcD8McNVhD0PaKaGyF2RPLSPDUzBI6Gy98YPsIxdFd6sAi/gf5MKw+9OSBt6bMIJOvYe8DkYzUgFvq7jvllV6X+52dj8qZTVZVUchxNkd9WqQbuSw+u17G+4TQrNI5JGF6y5dWLPvxDP2gMNvF22GiV1QQnDRAalnlrm2ddsjt8Ojwy/Y1JMdExin+j1I2oFfMa0O1q9/Q9cRSywMdrfboIdk0vK3eSbqPaFfZ/6fRUTIw9/GZpXE1dsZJGpfzw7bQ0AEpmiub+sqj+9llMlP6myB7BldMgwJRrxMnFWwpCBA5ySrVrW+3IBrrvs6F4J/Hs5rpYGUrC8BuYJucMdr6o2Y9hgkVzo1mSkuG41WWBKVAsAPcuvmyYPUn355O8asxDNCsXLI8pcpKsvASV8h+saqmkWZJIGDy0rmrsa7mc1CvwfmhjXMpdU0KGLY3okj8UdWzTmwdP/f8j0U/5Hk+fJF8VWVoYv0LzVw+SVdtdXYvjg290q0WUehgG3LN5lkcq79z1+NYlB17itO8Nh7EBo7llk0gRD85KA+kj40H3oEBhc0yG/afS2/9aEqp0wPeMuMaf5xBavwvE9znpTAot+LR56Gwo2AE+ZAwYL0tmAn7JHsUQW1vEpzdKGZINXYalOFYiV7FDF/5PY/DSZNJwMkeY+4KbQsX6kvHwHDirRLJjqK/DigJ3d44RYZO9oS+Du+R
 rZTr+YAV
 jsqvKaRp1ITqWoolbpHrl+EARIljSIBBKUCrU0L0K2IFSLA/slBWsMrZKc2W9O4xOUpp5WJZ+hkETmxVqD/ewnqLfnVvw/DF3XHNMx8yyPRjsYK8+ioV0MPBuDbJy9AMmoL42wFYxSFhBNv09Cwm9YvC9HGad3u8V3nDijTE4he4rKZd/+ylbf1b40R2EWmJUII70pE+c0ixk01EjH2cbkQGw89B2gtLQqwINchzdh7Aev94Mf7i/K8NsIQoS4hoiPmWR9mN0YPCYwKGXAhjq8j4/vS+BWj4yyvW9HMQYdnS42Nzd3OBo7h8OWfHSZNHS2ajwis5jr49W0DG7eRmkbGAUDZDy3Fwm94EdJAtpAp/PWCHbmqHQHMSATekCEnlUhib3dckYMat+89Qp5KJw2UnHdhlORs0rDdfNkhSVeteyl3zPpmpCzdvkSgb+EXBF12+zZ6C2F1u4BsXASRh41ND74+evtlrLIdY7HLsmpNKmfZR1S0Pu32eYwgeTTEJ15PPtaGdkm9cSKsFIDa1Oxlz/1ZOy0FTDNB0WewfuAYDNQyk9bgQJjkthPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 6:23=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wrot=
e:
>
> Hi Ben,
>
> > Thank you for the interest. I will include a free memory watermark
> > policy in the next version of the series.
>
> Thanks for picking this up. I'd like to work with you on the design and
> implementation of the watermark policy as the series evolves. One part
> I can take on is how to keep a proactive OOM within the chosen batch
> cgroup if the selected task exits or moves. If that fits what you have
> in mind, I can sketch an approach on the list and work with you on the
> follow-up patches.
>
> I can also write a selftest for those cases and try the policy with our
> mix of batch and latency-sensitive workloads.

That sounds great! Here's what I will probably do in the next version
of the series I send out:
1. Add an incredibly naive policy which checkd NR_FREE_PAGES every
second and declares an OOM in the root cgroup if it's less than some
configurable value
2. Add some allowlists to target which cgroups are eligible to have
OOMs declared, instead of the root
3. Incorporate a simple OOM handler that checks the PID so the policy
can select which PID to terminate

That would give us a minimal base from which to collaborate, and then
we can add:
4. Prioritization by memory usage, oom_score_adj, age, NUMA, etc.
5. The constraint you mentioned about keeping the OOM within a selected cgr=
oup
6. The test you offered
7. Batch terminations to get back above the target free memory threshold
8. More useful esimate of free memory on the system than NR_FREE_PAGES
9. Variable frequency of the checks to reduce overhead when memory is
plentiful and provide more responsiveness when it's tight
10. etc.

I suspect that many organizations managing hosts and running batch
jobs have built some version of this at some point, so I hope it will
be widely applicable.
Looking forward to our collaboration.

>
> Thanks,
> Lian Wang

