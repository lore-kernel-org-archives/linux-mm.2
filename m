Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DA9E606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FZ/ekusq
Received: by kanga.kvack.org (Postfix)
	id 3A4FB6B05B0; Mon,  7 Dec 2026 13:40:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37CCF6B05B1; Mon,  7 Dec 2026 13:40:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26B146B05B8; Mon,  7 Dec 2026 13:40:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F1E546B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:40:09 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3402540A8C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:40:09 +0000 (UTC)
X-FDA: 85518051738.03.6749061
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3BB05A0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:40:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="FZ/ekusq";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of bgardon@google.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=bgardon@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796668807;
	b=Anm3SpOERf6fcEwNTxGLrbuM9mEl3/+bF8Ujsuu+vo2/xpXCJ3KxRc+ppdms+52B26t+mI
	bfP0uxhg4FS8jRq5/P4tuwq8bSMlQOvRD/YSPk+ODnBHPKtcoYPH8hPtagMua/DV4xsQc7
	jvLV7+RN6ZQ4ncFa4r2naFq93pS/zZY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
	b=aH991fCiqZ591wYNDT2Khez2NbJQcNjXK7zNXQn4811mVLwfgc43rtu62NyLbUM/Gd3GbS
	k4YbH5UOJIiMineUYRRUU8BZdtZ0tC9fdlajHE/dkwJzs6ZtETXXEOJla4jLx0TAgKBnIi
	H4WoCiA7SkvasgC1NAqDp4WrM3VtfLo=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="FZ/ekusq";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of bgardon@google.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=bgardon@google.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so2695181f8f.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:40:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668806; cv=none;
        d=google.com; s=arc-20260327;
        b=JTMwH9vsOjwfeSzC05VYVfXr+v3/Kv4KNSJyd/dYTKEK3IUv7rcaqR0PbmjN4v0e40
         Ryzropgpd6AU0GamSNigWne7iQ7tjidHTnM3nO3rPAJ/yktj2PgOp/dOXKSZljySpHnh
         khWCPQTX6IbDyQMbK1LLlAjYlXC55+hV6TERvXbN7BNJmtaqTwnBqM+j8mOfEkz1uXLR
         qfvg/9lQYheQPvKpx+3uxbhFzhs0TKBwDKIntVzw9rjPp4Xk/fCRlRL4DzpdoAiBAYuZ
         8VcciX21InVUA3vGx5nZeKDaW8UtqgpEazmkPlIvbmhiY4foSGFkSB7SmqFpHEEBO/iI
         5I7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        fh=ahTjvdtue3hfHxAsDY0KZFEzv2A0sFjUb/6R+nC8pFU=;
        b=Cfg87nOngovIJ2gFBLIjCVKnz27yDGta5xvq0BaLjqt863MJFm+vVos7c7vwTgZXp0
         jZ3696vPJKA4RPyRAwstuuvYLB6dFtYL1rte5fPTVeT81ihVDlecyrOrlc5ow2YL1ffi
         09tZD01+kCkc/+ysUkzZG0ZYD/KKlit0RIVm8v5gXcWIH6DNlBpwgcXTZaRCkJ3q5at/
         3gS2Vw8BQtkBEYbWlW5JJinEjzua7IgcPZGlKlEHn8qQ5NwwDndRjKMksgABza7x6Jmb
         qlKA1YX+3NtvgQw9hJwMHqjeqL1xeNMalX4DkXZw96v/zJGhJNWiOfW9fG3vnsYoHEt7
         cmbQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668806; x=1797273606; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        b=FZ/ekusqUlfwBKTC4KjJQbXzr1z7cBcNlLHagqB9r9qoSi3e7zXizpxIlN/8chV5Hr
         ZSg4t+3x/qqs5pCWN351/+A1NscLygLjwnZlPhmM3vIkPsqcWWTrijxg5I6sbNXPbHOB
         6WEWNxZHOTgFzmt6c+srosvHgswdeMkfL5gVh0NGt9cXDhQxkZ/zwjTnoLwqIlzpjc+X
         VkVorRf7w7n5lSsew4hTt6g9hMrjb2IUpmG2Y8lUOjhItZxrQebCk/blec1/TZq3dRqH
         q5hvR8IvBkYGd23afpUVh8Gf7e/n3dHmuNh5IbLim9M3SKj6gkMbbeFFNTfOzTqvs+H3
         YLJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668806; x=1797273606;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        b=WLhW2gACBGDySiykUam+5qd1pqVLzSHvqnNkrLewF24nTCNaOXcmyc7t0iGUq9Y6IT
         LkfgTXe79Pqnhu6CzNvDsldSY32p8iiY6KsviDRdBgpySwlklRqXGxf8RIpYHy9FLhRp
         3FgUeSrZHxBtehW1tG6rc3Psl8i4aRFC6R7SewoqlWcphLveUc28DhY+KHeIxPl4ivqI
         MciEA8dD9zd8WFbSNMI5fBhZgCyKmb+nanCPKWc2t8pawc75TgcBeoxyoP5hFOrpxjyz
         C27N91rVqXnp10yY1PH06NpCo6Dl2PkEZo9FQpZqiWltURKVEFHSBK2U1l9jml3OUwFO
         8pFQ==
X-Forwarded-Encrypted: i=1; AL+hErEaX7MFqiPyiGF1eEKLgHYVsipJULSTKATFrSKa7vi81T0oFOoQX7m8Oc6ToJ0VmbnCTfKrHJFyCA==@kvack.org
X-Gm-Message-State: AB4q+uHnVER8W21lSaxA5YRPLXvr8R4+YU9h37u1d5O+GPGYvF8Z4i3c
	xMEeAjHZsO2FOS4kKqY7QlYN+UEtqoz/FX6Je08TtaPi5OPbo12YD4+MEju/WSpf33apYQuswDe
	+hTzDWdGxiSIbz850Unohdcd/+opjXs6fYDk3H1sO+Ds+6a8mgLWwRPnM
X-Gm-Gg: AZFdTZfP1/eapg5hfZK6XtFEvTegS+GtWw7MP0t2mT49fME/XgimGgFTrxLcolTFsSy
	Vg7puaQj3TKsQ3xwxdqraGt2AddNoarhVR4odL5rdZ6/pM0Q7NAvWMTG/EDrpm4ZsaRLDMAtLwI
	WJRwsjwUKM5S4++qs+Z72X/kWBKUXdwN+m/Wi0qXgv7xsZbvIlCHEKmlAUWF3pT7yvbscBeSaq0
	kFhgU3NlIcd1fVxLMjLUsK5rbcqWtb8ib0Q+Y3uKrTjtj1BC7dEqqhSawomRgKksWwanAh5cjAt
	8SEGsgjh1azZiabvBuoqS3pLxTPq7vISSFIh5gC6gbNEuIhsOst0opwrScS6LEXe3jNse1GJXwq
	wvQWojCKN61SxLfNWhUCBHW20vVTp8qRCrm24ww==
X-Received: by 2002:a05:6000:2886:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4d1e851dad2mr23121417f8f.27.1796668805292; Mon, 07 Dec 2026
 10:40:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
In-Reply-To: <179655145461.76477.1081548912221408111@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:39:53 -0800
X-Gm-Features: Aa3M54pLSSJVXF8kkc-vUqp1okGrYmTr-TUDyzEKSdUREzaFfi3IauFggO0iX2A
Message-ID: <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Lian Wang <lianux.mm@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 3BB05A0014
X-Stat-Signature: mteu1pzg8zursbjjrei9ps76pybct35z
X-Rspam-User:
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796668807-675969
X-HE-Meta: U2FsdGVkX18Uoo5NektnBbkrDMor+gs94XeWCFtyrUyQXuR9j3pWptKhB5JHvxvf+v7HektTJwuK3twnw1vumLLMjmOsxYAKP05gL1uEq611b0+PstNI7hiIs/RODiINrC+T+9pj4uhk9O2pfMFJTvIw4pG1bQDizPItYHoGF6loeCbsYZA4ktlMQR3EK9aNab3hnKGBXZxXadW9eoxxz2SJuHpfCG1rwmcfMYonvrGaVJ1aLRjPZuDLL6gilxK3VkAJ3TXzZBe9Sc0YzIEM9dt2/zmY8RxX1Q/gUc63kqrXdGNm/N+X17fJuc2d/tDFFwDW5nU1ypY8qujv6Md8riNLamXwH6qvnEK3sXyKcng3NwwIUlpqeUYZy3I6Oq+r98xt3K59X6gxkid9cmEUuXZJDsDhVpehiJ005+X+2kQBdR9O3McwSUl4QlG3pwKWKMAQzdidnHjq9KuXeiqK1KuryIL/ECHm7a6fc7amtyPH6rS1Ni8yYBABkDd7fJ9maOKho2zH+Z1wqUDAwEhnfgQDhqWs9ZRpQBOwtW5DjlC5Wg3hXaqLKf/e4fRwwBqK/jhThQxr0HuL+Rqo+iMaQdhzOllGWt53NrBmcNp35gq8M2exKMWNnUHf/xTccWy2740reO9wDBjz7WZxg9pVISyNUvvQ0Od/BQqBdBIcHk09VMUkQhZn7Wu5rzSvV2VNshdx42BVw7CL+lfYB0lIQwAlaFNSmIOZMseR4A04eReWILNPTrAtQAvlrGh7OrGCJl1vYZkbo2/JqW+X2r+OOxxzjw59b6tUf4cwmbPMobpcmSDT4LC2oLIfOcsXaHi+92Qye3l1wGf9I9k+H28+dXqjrBfrWXtn+d62mRob+KY2hMrsXnO8YmAhDFxpMTgHtk/f8jMzGxVRZha4GaJs7HlOhz7DT4gmO1iUtuKOJXARRKPJNQuwppSrvsKI3/buwIq3Cz/r4RW5rAg1MZ6
 989fbPTw
 W6aNZNgEhPZBsKOHLKJLECgYD2asJMTx0JflMpwEPl2/NFFl9XeN4d5+0kTv76Qb0JY8oRmryGkMC2/is3DmJpv9dFb96hEd9XP48YfPpx8hcM+BQku68zPuw8SRh/bHUwdzwvzlpDJ9tFgEWTRXaVL9tDz+FNfqNTP2apiWZBn4Z97pbBAxZ+6QLEMpztRIa+MEKHRAHCOzCon/ez+YPAErGyKNU31vgIRTkklZC5spORzWclDx4GeOvkSGBK/jA7f2cgGsxwrRqGaFZwVkEPsy0LBU1l0KCoWC1+EN/f+zmQekwF7Ez9VAyMT+lVas91DVR4idQ2m2+4MrzwhPd5feaBhmMidpdpFnmQxFj+xu5LN7pwSoRju/6nU5QKsA3Zm8WfH0qhex0+7YF1opdn5zrtbqv6BUF6Z/YfyJZbDEI4XKJDwX2Et6Nz4Rc89rW6m7H22TW68zNk3ACSvekSJsoTeaAcPoKer/1raXvJp9ipKDXycqXX8dbWRNutBVewm9+ZbRVK0w5k6vZXtNSlrGxnyAG1nQJiF+MKSqUhixJPLvuUF4q5Kc1aA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 2:04=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wrot=
e:
>
> Hi Ben and Alexei,
>
> The watermark policy would be useful to us too. We're working on
> protecting latency-sensitive workloads that share a machine with batch
> jobs. We want to shed batch work before those workloads stall.
> Being able to configure the watermark and identify eligible cgroups
> would let us try the same policy with our workload layout.

Thank you for the interest. I will include a free memory watermark
policy in the next version of the series.

>
> I'd like to test a batch leaf and a latency-sensitive sibling under a
> parent with memory.oom.group enabled. With the two-stage approach you
> discussed, would you declare the OOM on the batch leaf so that fallback
> selection and group killing stay within that subtree?
>
> I'd be happy to review the watermark policy and help write a selftest.
> I'd start with one eligible task in the batch leaf. If it stays there,
> the proactive request should kill it and leave the sibling alone. If it
> exits between selection and handling, the sibling should still survive.
> If it moves into the sibling instead, both the moved task and the
> sibling's original task should survive. I'd test ordinary allocation OOM
> separately so its normal fallback is exercised independently.
>
> Thanks,
> Lian Wang

