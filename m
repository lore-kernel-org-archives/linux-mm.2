Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF787606A322
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 10:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuOvsFLN
Received: by kanga.kvack.org (Postfix)
	id EC4616B05B2; Sun,  6 Dec 2026 05:05:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E753E6B05B3; Sun,  6 Dec 2026 05:05:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB2666B05B4; Sun,  6 Dec 2026 05:05:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B39E26B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:05:00 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4AB48160765
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:05:00 +0000 (UTC)
X-FDA: 85513124760.18.B5D1F92
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	by imf27.hostedemail.com (Postfix) with ESMTP id 61D1C4000F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:04:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HuOvsFLN;
	spf=pass (imf27.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796551498;
	b=fZ7dp1OVUIras3/aRZiaiVJ3PG9OOv/cvSOa/vLx1jMem9gLBcmKbOf/UXo/W6jJ3bTuzp
	Kmq46mFaJHnypEDTRV/nxX+gDjLvObXZjvt242uPqF+jsHfAXB3fpoNYDv928yc2HPon/q
	qfzVYaUQgANq40DI7LfyQ4r6blOMkVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796551498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T0Gq0nqDOVuWQXaihuaLzO1qBeh6wpVKyYYcbovRJLQ=;
	b=Uj3qhzRasQ7+7lG8POg/JZ3kCC1nTdbU/RkqYJRNhZE5Y/bissXx46bh0SW3pVtdlm0pZn
	hLPKKl30OVzBdzCSl6TtVDHyohFjIv6+AEGosgMI6W7obJUc/Q4I+4fXbPz2QvLXRuoZrS
	z0QqFK38on8r3RDO0fFK05hKDBq0q3g=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HuOvsFLN;
	spf=pass (imf27.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so17692315ad.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 02:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551497; x=1797156297; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0Gq0nqDOVuWQXaihuaLzO1qBeh6wpVKyYYcbovRJLQ=;
        b=HuOvsFLNxNyliDFuN9yhrV944U/vX+6uHl8o5JQCQrvk5+3lPmRcUolEfaCkwZjpOL
         xs/vx4b31gQ1W/IeMsldEHm8DNe94rtjII3SXoF5oy5rp/QrPHQePfkHOM5jePhqyTTj
         S2TT8URvt8u5p9ybNVyBI2XOjmiY7Y1XfzlYrjxyGi7ZfojQQPv/dCFtdGyhgVII/pbU
         hdp5VGwFlcdi49dPjiz+/cg1ZI0YmAhwsIsWb7URNoEU2iWZf3TB7QjPRTk4MBdva2x0
         5Nr7I2iwBfjg915548pXHZE0X44bUfT1w0lpN+T6N985fZYac4u5xPV+XJ0tamqJqWX3
         ZQLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551497; x=1797156297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0Gq0nqDOVuWQXaihuaLzO1qBeh6wpVKyYYcbovRJLQ=;
        b=hfpER1GfMxdr8UejXSKw2rB425/0bImw0uvbciKCxB/SmJ+MVlRiyWEuNR928AYpxT
         wCHl4f5OigZ0sr0ZA5TY7Kz/SF7dA8oDLLUgGKLi85knC2+4Hdow8wgj8RUce0zJNqEq
         a4j6zCP6tCXr9oUD6UC0CLYEDMTbjdxWoy89EgKza5JqYJ7lE/K8d4bpR54U0WHmiSy6
         6NCW4ezgagZ+VLJcwX06uIGjXb3GUVuUqGK4QgBt+xSJxRsTjiaXU/APQplYM4tcyJ98
         7ZOmcvYRkiGEk7Ux5aULI0KJv28Y9f0vIsKHGqFyog8w4lhMc+qnbJKVfO814rRboOBN
         ABLw==
X-Forwarded-Encrypted: i=1; AL+hErE3WiANqpOkOiI+0oJQqtolFyi4CIhuDD3V/RI1daeNd1TXuhgJhhCFZLzcVD+V1BZNRATsdvB9Ew==@kvack.org
X-Gm-Message-State: AB4q+uEIDW3tXelBz46WQAKP2H+IL2jYqgoboIkvqUKfhTWcrHd02Id/
	I1QM4gcQqNRVWDUEn1HTpKLmY4r2lb+8c+jREvo0QyPy2YHcZHsgDfOH
X-Gm-Gg: AZFdTZe8CPaOeEsCFJyON2VZaF//Vg9LfSc6lwxZP1+JplU+VJOxphjCdYFDDWDS0Ij
	s2lRQZ4WgCoqHPE6+2rHCjS9iagSUc6tBxIc1RfPt8qA9ASXoBhUihQf4bvbhGmxiBqmO8c1xt1
	Du6iWWT+xP4xJKe0IZxvdf5FNeWYKcJhot2T7tyVG5N3ACGxAaEcWkiilVfw0vJnJZ1S8pora2e
	iBbclNlwzVmLQyC+DD87Q2+bYqNmbV1mVMFE+qIYZW2BL0mAgxILS+XbAXgk2UkWebyg6ss0CKa
	Dqt3FHMf0FBp859/oN2tQAoKQPLDadit2mRWNHO9vSmhaUf1hcWavQS097Yp/AorFImnIDMHbU+
	SQtbJL/Bzd9135jiRKbpuKQJzGqrjpYRufzSqBG+FOYNmnWQvGfkPDfjclTqjAnBLP+sewbOa71
	GHsfcVRtY1hyJJOvV4c4MHjl1Otyvei3Ug/UVWEHMzDxIYMmKugN2buI/65tUp8tWmf9HUnFD6H
	EMiOxDgIXJzoWGLGA2UPrUhHW0KOdP3xvbnk1vE034La/6SEnMFdRMn5V/GbysSO3jVOtOspC3H
	1Kai9+oThOT0CMplm+GJ/dWNPCspljxF6OmGlNgP8HLrZQ/2tcIDLPBfy1Z4Ug2ShRn9z7t5NMQ
	m54OEug8=
X-Received: by 2002:a17:903:370b:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f1ba1f0d80mr78888355ad.49.1796551497091;
        Sun, 06 Dec 2026 02:04:57 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.12])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm35924905ad.21.2026.12.06.02.04.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 02:04:56 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Ben Gardon <bgardon@google.com>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
Date: Sun,  6 Dec 2026 18:04:48 +0800
Message-ID: <179655145461.76477.1081548912221408111@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com> <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com> <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 61D1C4000F
X-Rspam-User:
X-Stat-Signature: uwrut6mcazxghr7kxqakp9hcheqphcr9
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796551498-928046
X-HE-Meta: U2FsdGVkX1++BJ77vEMCvZDy6fpBSJX2jWPISfMn/1f0OITdkNvc0WNovajCjg/kuIFoI4QWfC6gp+1+TXvaKgS12hKOECCYgZouG6BDwh78rPh6vjqD/kBqkbjEOFHbutMMwfyGaxqIIjpcsX4TZNx0z1bJLf/LZfnTMAf6Hc/W9y0Ti0cozbixxRMeZwOSsiohO/gT1DUjTXzBzSM+o6IACPzapJXk/sxQSAELv3sXEqqHB2DdMnkuO+e19oeC6nBP+rnHBVbML0gmwR9dkS/zXGVjD91eMNxlYFED4srHKEyVKKTeE5q0Xyw2CAIl1fgFjCMfVv+7OHTV77uVCJnhdjKi4525fjelzp0rj2wF1oTRVOvpi5sUaUNZ93cdaXirAEcSOsgA4oJH2TlI3MsVMmV+G6eQAFVEa161dgg23izpGoKfUXgw4cD4l95oZ8lQwyyfXTEZFocPtEs+ByRowAfnU2zRFm3xkYY0hqgWvc7lQbE409lGicxzEx28QzuJTWUkjsb++Vml9lftSBE3i9eNQzwWmuq37nXABYJkqzVX3Ty5MzaawgsXaqzlk4st5NgHYn65NH+iR5c2qiuQaO9wcXKHpLR6xH9kwXC17Fc6TtIcqO6ASpLz+P+yPlAVL5cuUdu5T/fYe40QSMZioFCs+j8lX8OdzzoD1h+SUBy/lG57ezxVSk3HAomskeSUdUfgAYf/AlBcmB9/vQT3NDx7omurIVYlcgqob1Ii4XnMEvLgah7C5u3Wv4bTG+Y0bZVWPDxnNxl32ErW/JdWFkHexxDBEdRPfw+lG91RNpX12a5RzNLE+NaOAmQZL2dPsjsO6+c+h4iXaebiFfE+2m+40qlhcwlpHN26/FABDfs559KuBJNNA/dyJAXlbgS7zJfwrMRIb4KW3UhzAZf2QRJowN9x09hsyyWRquC/Savy8lYxrkcuKj/O7XLValHwJHkeCQTvCLKcNbf
 8VLFjWKz
 JjsaV5FlWWq2R/OmICzr5WU6OXe7nLFxS7f9aKdelxDLyley8l/ZtUNMgbbz3n1HYqRO/WeZDvJqNIgn/HZIEUZY6Q9fF4TEyYWVn7tsG4NPSQyrbVA4HYDLHYwgQ91c2FTREcwy7FP88d5VRX8vOuDNSBqR9dLG38lAnI81aS97D4OXQLoMzrzDSQObxBV2x2l6MQvMLqU95lCo6V8WDF38x1JIctX46daQ0km6OkHGJYNzqGu/3VOT25+541vaBEKNuP45nOuueCizherzPbTrCP3igy+74KEYxoYkke+Koxh2ljmJ2rgqmo8YH+Ywk0RPjwCCDYXr8b0GotplA/YMYN68Ue6VEon3ZHotAQs6mS15nozIWnrhEYWwVyXvalvDXyXyfuXzBFKGZ2r6ehsOC1rFmPW13m6H2m7D5XrnRx35fdfqn/6OXAz5Q3aZOozLgu72eYJSY8C2YlDAoRWO/gswDeLeFTkoFMHClkYDO2yZCtgo67uND1x9pEg6prxe4jLmJc3r62Oz1shNXbuOb4z72/AAyYup6jniFaWLWcCerLe4NnMXkSjtXLzrpYN+7mSxN1jEgzdIwU3hknG5tWNrif6niylF7uB/PTd7Vqq2odLJb6+wrAIZQTmPmtTzZDOgFptQxHXIjGY4v3Ydm2QjUAyCjYT2r+Wc/ga/jdn5Ys2gxMVIftny5ru/g0JCn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben and Alexei,

The watermark policy would be useful to us too. We're working on
protecting latency-sensitive workloads that share a machine with batch
jobs. We want to shed batch work before those workloads stall.
Being able to configure the watermark and identify eligible cgroups
would let us try the same policy with our workload layout.

I'd like to test a batch leaf and a latency-sensitive sibling under a
parent with memory.oom.group enabled. With the two-stage approach you
discussed, would you declare the OOM on the batch leaf so that fallback
selection and group killing stay within that subtree?

I'd be happy to review the watermark policy and help write a selftest.
I'd start with one eligible task in the batch leaf. If it stays there,
the proactive request should kill it and leave the sibling alone. If it
exits between selection and handling, the sibling should still survive.
If it moves into the sibling instead, both the moved task and the
sibling's original task should survive. I'd test ordinary allocation OOM
separately so its normal fallback is exercised independently.

Thanks,
Lian Wang

