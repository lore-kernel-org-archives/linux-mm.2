Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBCEB606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezhEuDYM
Received: by kanga.kvack.org (Postfix)
	id B6CA26B00EF; Wed,  2 Dec 2026 20:35:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1D446B05B2; Wed,  2 Dec 2026 20:35:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0CD16B05B5; Wed,  2 Dec 2026 20:35:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 760536B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:35:15 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F23301C3AE1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:35:14 +0000 (UTC)
X-FDA: 85500953748.25.9B66D7F
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf04.hostedemail.com (Postfix) with ESMTP id 36F6940004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:35:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ezhEuDYM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261713;
	b=JckuEbm7oQNVF41gRxEv/kpYBdVFKXf9SNhrbq8LfP6FYqUdm8dOjDM5i31RRoYhdHLO+w
	283qLHv/zmeWn24txRgvymcPN7rEYNx5mrMOl0zsKiPBn1H9d2IGtxK2h0jXcbKdagBGG+
	QQEwCupmoUIbIVQyCX2k32uTI/qruiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
	b=ylpQedAgQYd9FsBQ70g/xBjEz+E0psSzlEBCgzHJmPfiQyDPm5+A7DgyLzxkmNVuiZyfY5
	ZX09ercLx/nNI/KbHSR9sTX9gXJAzASDkszlF2PzeXNNFVjAgLl9CB8eoQcI4F04VXnxsz
	1g1cLstjU5yn8h/oMioGIjANycJ7+c0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ezhEuDYM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so3978761a91.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261712; x=1796866512; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=ezhEuDYMHaZwg9xlWYh+LNiJ1Y4vdI/65zmKlWjTJX6oUbj1cFpcB4OGfzKHrGrwOF
         w6xRArFmsHy2Un5RLHrK3DKog+Jq6G+/ylr09iFjF+gOahXTPQftHb440SNKvqDtEjn6
         jexlFggaKMIg2CD3dbtOaB6y1ED/m5n88v/N5hzGeg5En4rn4sNvFIKYkpAek+p3sMAU
         BT4rDsQxHDvmANCv4s4gkwgr9RonRrQZo3Pts/ZkOX6EU+b55D+y6RVQXRlK8cBwHlCg
         YXN2ciR1s5qqffkDr+h/T8ikntarjuyZnl/V4g/CQjTjAgt6Y+Uik0sURjI1vcYI5mnF
         7HbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261712; x=1796866512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=QxTMTMxRQCxM5cZTkbxs//KWtZxX4km+InDYkEf3f3pyRehU195U7STC60RhyYUj4d
         7JJb6ev6/+JROoU0HbYKIgpNmvY5Fa4c/EuOxgn3tjCLX2lI0+7vAjXPHHIn2wwgapHz
         dvKiZYQ74TYWtOouD78swd+hikg/JaT/ynl7jj+i5WA5knkchL1fUFHl5LqT+ui5AKcM
         vpt6bp/ag/NexNJgBFl25cWFY6rMiXwzn6F9UiJjqcCKrmUE9UfiLCwD5v/cxj4uY3nC
         Ynp78FzlInhnqSphvH/3tf5IHj4dMr2Bo9Xb7GXUBnyiwu7b76rrVIEl1xF66VQedl4P
         XdcQ==
X-Forwarded-Encrypted: i=1; AL+hErGm35FfBH1kcph52x20tvdacUqQ3L21qDVlCk/640QiloLDhdLlIANOkA7lKh4CvzjmP/oekywm3g==@kvack.org
X-Gm-Message-State: APuU4Z/yhE2dABv5G3ukttHyheocEaujnl8Q0tcB9YDWpdC64azFHN4x
	AWthd77PhkxlaSr4dMJFo1xGAlXOy1lmCFoEXQbcrWBiPdWYl3u93njh
X-Gm-Gg: AZFdTZctYhndtGl7jys3qO1xt0CALyTwDQCHDyVIPj+wk3FNTBkhEyAchM3i9OLXmXV
	9sZPIxUeyGLpriUvEbLQBTFrElJZ+vzapVdsdBO+5vXp57gW1wruUXOP90qhHhTuM1KSbNEj3xJ
	8CnRdhTkAhu4uH29cBb6YM2WjmyvRS4GsQfuQF1hitTDVfIdNWQlYcls2mGv9eAhBt8yF+sN2xa
	Sqt8zf3La49oHT/m7+mHY1tjM7udnLZo4/hHQGVwlNi5IGEw1oAsox+QiBOhaiK0WimsoZOuHQ+
	chsPgiQVG+zVKPWMtrO7SPgzDnNdxNGDkW+/fbVLYA7epT59yna+zoqGFY30GqMnHbWq/4hJYlK
	HMEFFxdbxhUzsQJhxbhgYkAk/n4RTkKElOQ2vEC+FCvWxe2WGCBkySjHixrcthlViKe4W+NtQre
	nSemOhSpI6jbjN+xc8f91ZYjyP81T9IogVFz77PM6cKIu01LVeAUyaLUPMwivrCLQmlTiq+2s2G
	xC1uBIGKxV6409K0oFfGsHyGdJwDgNqc8MEntfrBmuQ2czVwKeJWajB2JR81r+E0a6o72FcOxLm
	54Lh774qBoZ3YV10vBNBsmrlHc07ErsHpbB3AFJqhdpaYONqZrrJ30uzuKgKYCH0jlmlJMaA1t3
	v72hv8qHUYX5y2VSvjXH7Qv3l5R7FvPxT267xf1kM/iO7YB32MkG9Kgfz
X-Received: by 2002:a17:90b:3a45:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b41cb0ca88mr38728415a91.53.1796261711940;
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78769b4sm1638345a91.10.2026.12.02.17.35.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:35:10 +0000
Message-Id: <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: wn4mn3t6rfyinzijympz91m4exny1jaz
X-Rspamd-Queue-Id: 36F6940004
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796261713-516634
X-HE-Meta: U2FsdGVkX18vvAwGlCQEOb24SKqgS+Dt8csJ2RqTpSxnZYZ8kvkXiJTovsKcdMssBvd4Nja4r+B1iF+WOda71KZY8+FVjQZaXIyIBo10HQ94MTgDyGPFnhPR5Q66sLxTxm21kZN4wDd8D8SlSkf/HYMp74fdGSLj3qLgHoV8Zn3l0cJ62yxPETshl5NmUxOOIInRut2qlvXHntUilDUPzn0uPQjq9zSm9JTm0uiWOsbb6bi142KJCVkl+wKxoBJqK7XVBKbmzGAZIrOIM8yiQfQBvx57JNyMjEmLvydFv42PH7AUmQTdDkvyzqoyqdBxhCOqLnewEI9xEcO9xiaW63f6mJhdLartyUaWa5XyAHsT+yYaWYxriSYrpU/yQE2dEDUFm8ENHNmqTpowEmO+oNYleGN9x1k2LnfzgA1g0vYg7wI/+ASLriVMPeTWWb+TkLBVd8rHPqQD4c82YSi8cTlc8xY6x8EnuwGONDT4i6XCKSltahyNYxFQlNzIVLudJbZSxNX7TPbsTzDR998IZK6D8OHfmF9sPmRxH0DZrHd50Kq9wU7jPzOV6Ravt4fV8VfcVAapJ9zRK5CYI2dlzDSIvBI/1CpjPNDjg7lrZziz52c6SoqTh7AgnOmQyeRXNA1zdFR1DQRRj2DDR5UypWe+sbYBKWC3W/zoLYm2vaZHM7xaJwkegp1aLJUeRez3umPlU0JSKJoJ0ZsSSfYaUUVrxMYNVPmCcaefmGdQ8OLWFzWgXufkkE5MlKuYdCEUkzViauvNpXix0UelzQjiTzTgeRxWb8YSS9G48lU5Tel4INDSOSlUZQdBGeH4QRbCRQ1+k0FF32JjCPnyAs9aRdwYWNzQFYssX6DoimoWuaCpG5s3BwSBAa/9dn2CygqZImwCY8uRyNDLuaxbR+t7aAc4sPWQbFsjF7OnVerpH5HK+d7SVK6MzNytKo8bNRPvKz7A8Fvz4K09WGM2Ijr
 3nbcKBHx
 wM67wiUF5HNnwZN+TqHNqS5IvuTHc7WqMr6HbNfi2ufXP9M9Ms52GK31/bc8cy4GBHnaJmENyBE6qpx6yXlPzGN6mMvjFvICoFgPeVkk0NqZyx4Ysz1m/02e3c/IBIdcBYnkcprINhGgXYIB1PMn/AHYQOSerVangqdNM6u9Tci/B8S9TUoTHhKSAgl0D+WIeETl0Vq0LMqIOvRbMSfev2v4PGJSMZ/t9FGa5P1i2im8MtYYMhYWKmkadQ7PP7z7u3lALfDdHz4M6HjvK6JEc4P72DBziudAw4zj0t+wfhA9Zy9j77UUOiKiqSXAG+9wVo1gUgimx9udDcIPVhJ5H19b07T97+W22kOUG9DLyAIlP2GQs5g2CUZOJTX6yUgVEbQFoChYaNtTW2zmZsiAuucf2ipWDzbWt2zuutnskIqvWjotxBwEWGm30tiqP4tf3o0C7LmYsomk6byoZ+Jr9PVZR0LHKgu3QHPquKLbmYI4VsXODtOZ476db+ZVlw3UrTQRcMFnR14mWldIxBwMhsBnAeB7yxas+LsagPqEluB7v/5UabJxbSAWLNb9uZeXjzL1zKJwxQ1bIU+g4FNgsQR+r5NNxkWqCwfrHFksi8lBSakT8lx50eP4NnXm3hZFE9k6zMZjpYu16ophTO5wa3o7KeAuB2D32StcaP6fAa08zn7ZJI/YA6JkdWRDxoNC/ZfKY0q6Ju01/Za56a8qPxAuhi7TdGwPFKa9pKwLCsaSe+gP/y+IsLo0e09qDXxI15tzVlGOBJdX+31zYCQLjvyH++xIgvjTIBJEF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:04 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> It's really GCC behavior. clang does fine as-is.
>
> Because clang ignores the construct GCC warns about.

For the variable, yes.
But clang keeps the tag in the type of &var.
this_cpu_ptr(&var) gives PTR -> TYPE_TAG 'percpu' -> T.
So this commit will remove 140 such valid tags?
Doesn't seem fair to clang.
I'm probably missing something.
if not should we push/pop -Wno-attributes around that one construct?

