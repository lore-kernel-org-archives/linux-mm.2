Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A71E8606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjw9pb/G
Received: by kanga.kvack.org (Postfix)
	id 322D46B05B9; Tue,  1 Dec 2026 11:43:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FA8A6B0621; Tue,  1 Dec 2026 11:43:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2114E6B062B; Tue,  1 Dec 2026 11:43:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 033396B0621
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:43:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7DA4E80F46
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:43:28 +0000 (UTC)
X-FDA: 85495984896.24.902C30B
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf12.hostedemail.com (Postfix) with ESMTP id 80C8D4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:43:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Wjw9pb/G";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796143406;
	b=wzz38IsxS/zAGpT3DwpQMmSppKyD0StgVwI0/5YopS0xc7G9ZT+GmaQb6gp/Q9l3LJVWMa
	OdHLoFmScfo6E3XIsJS0cMqcbVUynPbv0Zp6W9ApfTNL9sGU1SQyRQq0PiFhY3PUcPTB31
	dbDQbehD3tqpdXCKI4DjyKRqHQSOgVM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
	b=k3y0PwMkPiJnXWByNR8UcQ3cn2lOx1KJel/ld8sp3MgaEkY0/6l6N/MkUjPTXxTpzSqLPv
	wasA3WPOMFXAR5qHmviqAMNgtGLrLA16/6wRP8BqRhUVsc9pmE7xG9tX4C2WNEXFRPAeIA
	8igHHicmZX/J2zVwUxqCuRwn9RZi+bQ=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Wjw9pb/G";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7184726f8f.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143405; cv=none;
        d=google.com; s=arc-20260327;
        b=QB8CtuRmfwPO5um7dc9eLKx18g2URb5/j2f1NeK0sViKYQlvAFrlvOEfaLgLbU3NWT
         A7+JnV6Pya2zAGyHiL2M1gjd9RzjjCO74GGU2UZli4gYezBCgmvDHRLT0Y8pL05N7EO9
         PXmefSdOr2/H9pg9SJXt3StQIC4Q3tBKkJ6nmK3kEmA2tZeNsMeqUgZPAiJ3GMOg3DO3
         +7L/q0Al9g9I9ADJ5C9eN8D0sBHG1kAZIRZneWoj8y10Rv3zD+YDmfMIsPDXxmC0JWJW
         TEd7tOmQ2nH0OK48P/5JGrZ1zOkGFAfg+Yl6dIFgxwnVDZEX9YJ48kHBquBg5t6n+KFK
         J0Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
        fh=RabcC7rhtdqGqVqqsjAUoaDkDsEifiwdQjZ0gOQJmLk=;
        b=C0vWfAxzLUwZqxVWwCPs02RuHRJFSyM2VvacQJWEZZnZTlJqQb+V850nBr5BYjT2Lm
         63F+sPBz8BLSE2KQfHSPjJkOR0byUDCJs2qneKK5CyACGEnKnmpyHIhD9agM7mAu4REK
         T9WFhxVQ/4I8g6Te2/vNELvB1/f3FunSSVtjje/REXol0rbrcRhZMbJm6ssz7GAKefrw
         JKvkdq766eXaZPxejyN5+C0OUZTpMZ3pdd1TUXKqPyPPFkmKq9Asbb3sov56GtKTvnNB
         JWIBGhPlhMwQS6YlOVGiBZb+UbQSVer9nAkoNYN59CeQDoltp++Lk9CgBrap+kDaYkww
         hUtA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143405; x=1796748205; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
        b=Wjw9pb/G8PkXmZPlZQR0jMvhrcWslvrUJQ1BBi/IQe36yJS3psVX2dkqZJ/B0SA8k1
         dkRF00TSolafAF931DvTFKcA3dQQPx6e8Z4dB3Q53BwQoXsPgtd/ApLCX6StNeVk/SOu
         +DvgvUhGz8Bk674sspqhrhfmU9CkfukMdL8BhAajNun6ALoF721dELvzNJBr6uELquQV
         ciERzw5WqliHxbNQlABZF6gWCQ+gkHXLWRNlytrhQb6Flx1XtUGJvxPg+msVjCz+PB+5
         2XLN0+sEqkd66BCVpggUatcCtsP8F4fjxRiTKtGlDRTSmkyp6iIiOJnGuVD0605QKxJs
         wxZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143405; x=1796748205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsLKEfmTdkBXAfODfwa1qyNuRSSrkrnD32enz2He2Wc=;
        b=gwmWlzJPTyOiytYbx4Mk6A7P3kJOlJhlFHvNy6WJFg4FDXbQUM/a0nbTxYF+MXTFlP
         sGzFbV+8QoMxFLGwEn19Dt+FZiQLh/8ZlnnKs7L0z4QydcdneDjHZmbiNuteEJmJSvaW
         MmzGXdAuzTtzjQ5qjhoYpf3pACH1qylLn66MVkpN0c34QQMyWAlJG+6zfO7v66PqoQ0p
         /oEzB5VwlB282ITKZ7pf5YvbU9f3YNwhPpcob11p6J4QD2a/4D0AsWO6dlXtbL3Wg2W1
         kcfDGWxLoE8Op+zezITVBY1oRnp5RTb3mSDR8TIUrTZGySa0sSW+K/AvI1E6WaAKClt6
         S2Xw==
X-Forwarded-Encrypted: i=1; AL+hErE86mPNlOfH1qXHKdN+nWCBP6azZxqzxDhP2jCwH0H+LMk5xziFikqlk3r5W4joj5chvLvU2cxMUw==@kvack.org
X-Gm-Message-State: APuU4Z+BvDgbqOBFWElDY3JwZGSuhj/3yPCmCotiXbKZIXHTqKfU5eFn
	fbZKkVg7mVxVQfodijExDsb+7Vf+TlagvSq4P42wCoQGjD0XlyG1jzRBnP6aqCfOTavMH6J75iz
	sUwVXWj6B4u4elku2SwMRtpSwePfyHKI=
X-Gm-Gg: AZFdTZeuR9XOU+J/AJlAEx5/hAO0gr4CCvTsEl7weErSlJ81Owzxa+gjuih/tmA1SAR
	HIt7r06L4V5hGvPWF/G6bkoLQTYJPyiBhC0SKU9w82Qj2jAis4vUxz7N7GXn4tbNgEriRqshM1d
	rXbWZ8I0BAtC5gi5y09uZRf2BHPTQQBWjzndblh0V3MjZscAsXh7iYSFs0ctUtHHSmV40IAYYRb
	rNsjL94O0QjfyuhRAzmVVgaBNzYendD4bTYDoTOHqlBaHAIOT+G3OKZvkkntpCIgFInGDBDCQrs
	ULgsvYyqlIvEYTJLre1EHI0K5T760FbjwfAPkdURY9YHE3bhX6skWORpvZ/F0Q9DpxVjodujInv
	vkD+BcVcbt6jD7VqPhUPmWTIKC29h38ocKUXn55QDueZ89p2SHIzpS9JiWaFqo/1T3Y4Ny4pWXy
	10GyakahbJEji0znWlObX/uAR+Qo9zzhLgD6efCzZlaLj+I9dfP8wd
X-Received: by 2002:a05:6000:3106:b0:48d:ff0d:cfa5 with SMTP id
 ffacd0b85a97d-4abb7787bc0mr78112482f8f.47.1796143404649; Tue, 01 Dec 2026
 08:43:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=OUt4=wqDLiPvYuiTnkpuZYnszkuNQScNR93hHhVPRRGA@mail.gmail.com>
 <CAO9r8zMMGem-LTJQseT5xSSBjfr3UX2gzG_ftpw6+KF8m9v5yw@mail.gmail.com>
 <CAO9r8zOY1E7gCYnJZAfKvyHcbj8e2WVuXMqsaPGPsKR4-9itsg@mail.gmail.com>
 <18e53459a8013078.3137322e32332e3235332e313736.12c7b6.0000sendgmr@google.com>
 <avVVRYkIAQnLC_Yu@google.com> <18e8fb5c1c4d127f.3137322e32332e3235332e313736.289d37.0000sendgmr@google.com>
 <CAO9r8zOtL4t5pwQOE=SAWeg=k2TkhtNXgV6CJJGNTwuTebKpBQ@mail.gmail.com>
 <18e8fc17375582a2.3137322e32332e3235332e313736.2a6db6.0000sendgmr@google.com>
 <av0L2-OtxcWpQ09m@google.com> <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
 <aw5X4jq174p6GMti@google.com> <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
In-Reply-To: <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 09:43:12 -0700
X-Gm-Features: Aa3M54oWEQNhieZr8EXoTmYcUKf9kKmGa31MtZQGTbtkxSQdL1iSRr4EVu6WH98
Message-ID: <CAKEwX=OMHTTCqDNmu+YxMS_sURAw7K7Db+poa=W_aJJr8iqB2A@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: zsmalloc: make shrinker compaction budget-aware
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Chris Wiseman <chriswiseman@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: h8ipxh6i7irq3xak4uof6ifxnck8qo3h
X-Rspam-User:
X-Rspamd-Queue-Id: 80C8D4000A
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796143406-807916
X-HE-Meta: U2FsdGVkX19gutHBIxL6kBhNqTDBDWi1yNRFNCLWwcvEAWlN+CgvEjp9DD9KdkizFvoRUiRmXsqVAouvAsrOxo6nMHvsTFqyd9C0tnuuYLI5fywGz8zb9SLfTa7yF1tbcm6rX36WKz4wIGoFE1GoSytSJSqZ0nY2fsVy8eX0ti31BApT1JdprhS3qvQLuaPdY5toWd6Ondm73HWqRK35Oc3G3xMmimCf/rJUT0jdfmLX8V914Do0UXwJzXJfuFmYXlXfW686zh+EX4X8DMfSPoEZoNH0cAwu0F6qHdpm456gz++CPe9DKrpoqs75pKeoFaB6P4CtonQkKUEHMOSiQh/iFiYdH4jjOwhrLgwDCLI1gg3eodSJC9lpbLWcPllrb8xd12QwCCxqaFS7HzmFwllMonRf/uTBsW3b1I4gKpi5rUsbH5KUbqvs2J32qGxznLcXtD78GOFskim1knSn3R+WY6aw742J1jqq1Dq6cQsPfYLNRIiRTUBIctzKMB4vLefaFVHJGWg6PtDlxGPLyZXFS/K0TRSf91bP+Nt8Bv3V8Jm/7qT1XLS7MCJzFqD0VR0GGSaJx4hCOcw5p94cckiLesvczxXp3SmzcC61XHgRz8mznC80cPH6Pye4Dumdqo5QGaBbvcXfubGNvLUsBEY3zYtop5Ylw/TNxc+XLSoOmI1WTaqUgSfgNseZvClpL0ZnHsqkhmyYN8DV/iXvXzAQYT7vbXGkW159yKLHhCfeMXoj3qDKRe95BS1ftY7t7Me31QsUZOCL+1mTvbHwrJqpDAGBuvJCYzKxbAiF9I6QITXBdD8Jsql2+u2txKu03Kafl9QKDWccvHmQs/EDk8xTiDF0KJ+6ztlE7tx8RA84zpmYCaMVgXBRWkgFpOAVPtJNuDGKkzo64QesprdTQiqlaX7MJpf9cVKABflV0bfTGszi0LF2HG94bB+Hm5Jg+JC+jy/jrAfNxGtp9R1
 59RtgJjz
 0yycQw+CnvNf4waOR/M+JyP6nmqR6BmXasDyE8ZdR7t0WpKphiR0CU2nv9RIkMiBgVlbR84kN/EiVBlddvG7cF+5ECtZ/VSVVFeK/qVXBL8CehidhZ9u+LkduRcmMEIA8f2NRH3qzpWo2yBTUer3ZQ1MBa+el6xf3gUqYVj6mY0lVhutbDy/8skG0SXpdN+DV0MyuUzwtc1wzsp5xYPZ8Yy033yHDQLOEyEpLnEEKd7g3fai0PG8UkysJjvLWEaU7Z9pERoWUNZqUjkwj16wrw1EZQI1wBdKgxlCbyZ5/NiGg7jqeOai9hgnM1cFTEpNXgUHk/BN85OKjFO23mMKPp1tNIMtKOxDjI7lrlJnJuWQ8sMspJ5kyHbJ2VEDAlsEhkkti19DPlzV2z5JBRnhyAf9IkOUhQiO3F+tgdtakbOzWn+d7tCwERYys3nYlDAyFqlWMSIygmIQ5HutUbjWxpVzG8ia9T8YvDPbicKRnhrJkhXdDh1gGnBvMiWwy4KmR5uIByT/doylgW8ldqcpcYT55wTyjfZBI8DD+l5ntsUu7aEJTU0gxmAqSyrpmVxLD166TaAlqgBh2AZNbF6mAZItprVFYbQlFnAQtd5oZxiFdI4+eIvZCPErMhcBaVMlKVnlGvzXd+BTusvbhdH6qC/pM0YzgdGXBc1uWsP9qLxlwCe73DGRbO3JxQJyYvCZJ1rpwCcaOxY21IsOXHoy/LXy7PQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 6:14=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Mon, Nov 30, 2026 at 9:17=E2=80=AFPM Sergey Senozhatsky
> >
> > Nhat, Yosry, are you fine with zsmalloc shrinker removal?
> > If so, let's land it.
>
> Chris's data shows that the shrinker doesn't help save memory because
> zswap tends to fill the freed slots anyway, and it actually hurts page
> fault latency. So yes, I am fine with removing it.

Acked

