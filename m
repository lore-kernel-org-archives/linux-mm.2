Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09B0B606A6A3
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSkAZgY4
Received: by kanga.kvack.org (Postfix)
	id 2EC426B06B5; Fri, 11 Dec 2026 04:48:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29DF96B06B7; Fri, 11 Dec 2026 04:48:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18BCF6B06B8; Fri, 11 Dec 2026 04:48:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4A8D6B06B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:48:13 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 74B1CA8632
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:48:13 +0000 (UTC)
X-FDA: 85531226466.04.E53CC24
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf26.hostedemail.com (Postfix) with ESMTP id 850F314000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:48:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cSkAZgY4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982491;
	b=IjbosashXZLhQnqPaIYGalpZFmdCD8U8zqYq48PTvEheCUuseuHK57bobSvaBTup3KdB3w
	ey8LsQKMJgLcI0Obr+QUXlko1YvXV+uHQpmu9rmg4+KJhfOhFwxB884m9hEIOR0+Okv2MD
	lTe8zSBdBpG7Q/G0vAFYPllVjjlGGso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982491;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kk5ei6r0JcMCKOKAlCs6CgOh0oftkWQSijb61/jH5Gc=;
	b=XDx45XX3tfaspoQcBOHuNfHiVCFP2cZt4BqiUoSrkmz9In0aJfUFCi0m9V58+Fa/KVbc0O
	uT1qIyw0U2G883r5xJKG95i9aDPrC02lyuL57m8/Lq52xSoUb7j/G9j80IoZ1juA+twEu3
	ETW1ePB0NtG2MInd09L4QwW25Rl29Dc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cSkAZgY4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so271208f8f.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982490; x=1797587290; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kk5ei6r0JcMCKOKAlCs6CgOh0oftkWQSijb61/jH5Gc=;
        b=cSkAZgY4suxcC0DcHu7zn6ydLUGDa0jmgbFYyPPCb46oZ1V2niJIno6aB3pz5N8ULp
         Q+IJjA8uS5QucdJWPFpfRKtyZKBJa6QCOtjmT9E0G4oDPnsDCydCluBIGYU2RUt7P37K
         /1h0hG4KY9cczoAVPLCZ78fc4vsh76LXx9Gy+TEkgjS5tm+BhPmh5xRuFAlP571Ytc8F
         Azx1b6fRjYCxLpj5o52Wjaler8kmhg1nPB0ELkCL1xy+hHth4ASewGEBpQZP/fW4M0kg
         8/1CgOGA2HbBCIV9Gp1svXptIgUenjklAVLv7BfLtHjorA6bL3kCuWy4usJ0pbHjcRBU
         15Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982490; x=1797587290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk5ei6r0JcMCKOKAlCs6CgOh0oftkWQSijb61/jH5Gc=;
        b=nEc4GY3p6R9m9+uI+K+qOt5rWEKjPQHBrGuzXmIQMcX1ncOlhKDDLGS5RlW+E1krG4
         /dgu+tAVoFdL35Yas7bKvmE5McjQ3b6hV/OpxJvvoGbrie84QEJyeTK3hD9mA9zW1gdH
         690Sk+9inuTkC72xko7sqEHXWD+lAayeQEBXAtU5hFODYKrwDLncTw50mpqtZOp0qMta
         nJQL3A2fRTP5OobiNGy4hI7M3eI+o6kDHztCCnbJuyXAYoOErd0z459MPC00mR12y53Z
         Uhad795fpoYtlVmGJnrbDuKG9+9DBUStaetwKv5F90RokM12T54ZdYAXLhoQI1tJ9NUa
         dYzQ==
X-Forwarded-Encrypted: i=1; AL+hErGV1dJ6n+uFLvrwpWq0Zaf1UVKxwGpFEZhTF0JhFzeGaIpg6/0SykuJQ5eNDgvRgboW1My45alKWw==@kvack.org
X-Gm-Message-State: AB4q+uFbAFi8SlJi+ss9lmGE5/u+8WzyzdSBTq2A4KWmBcWCoar2m8gr
	tZvwvU3yPtBmomjyNInFt3RYOAIS/uyE0XKeKRQX+cTT5IqNba4C7r/8
X-Gm-Gg: AZFdTZez8x6PFNhImywGY8qfHjOCYx9TT5yL2WcLVq59uD+szQZY9h3S3c0eHw5Hq5q
	QvC8RkL8zH6325wNx/QVweiqn8uMpMRyfOwL7ubnf0YIg49NDfOsWV/T34EjNiZsLkyq7Jnh13D
	uxZYqTwtnmGfDWD/hRqekzj6FeedKN0DViS/qPDd7NqX2SLU3++t727gf1cmC56Jz0Dx6301d4K
	ioSX0l44WD/aMWczbsPCkfYGZxJFxEPmq4v9z639BYqZfaWUvDF0Z0iwye3On6YEjmiK3im1FY8
	q6eD+I8AbGcl8E/CyJ1zIpKh1zLQH15Rc4loZoZt3uC9yikTK+Jv+NR3waUtPbglQ03V4Cg2BSw
	+lcL8iBt54qxDZyNdu/Y1Bs6yx6W0H+COyAy26VOwqUwyc6wbrl1J9RrF26gflHeqTT6A6g4bYf
	NUaPC3AKp+tPaeRw/Lsbn8MGEwJjFtClYNVg5kP16LfKpo8V3uOMIYnl/VlZDSYWDgRFte767tP
	xvW/bPkBhYEAEz5KsQV75wFtoXbOdDm3wgRGlLLIW9GyOIjYwgzhZxbpltOl48sXbKRJbKsj8sZ
	5zlCcuApRVzW9zYd/nlZMHLcTUASEcqDJ/d06el8zrm2BzwyN3Ljn3mgzA==
X-Received: by 2002:a05:6000:481d:b0:4d0:84bb:1907 with SMTP id ffacd0b85a97d-4e33ce8db8amr3468601f8f.25.1796982489924;
        Fri, 11 Dec 2026 01:48:09 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b2124sm4391967f8f.19.2026.12.11.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:48:09 -0800 (PST)
Message-ID: <0552f88a-d431-4ea2-bb11-a17704e19789@gmail.com>
Date: Fri, 11 Dec 2026 10:48:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] mm: gup: remove unused argument in
 populate_vma_page_range()
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-2-e895230d07d5@arm.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-2-e895230d07d5@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 850F314000C
X-Stat-Signature: obkdff1h7paeusxsbirffctezp4z6q4n
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796982491-838841
X-HE-Meta: U2FsdGVkX19FwdxrHjoiFgcJeDZKB05pgvpw4v5WDtXXCopG2qqnKakfuA7j0wC/bGll2icp0fx9NyW1S8qkC6JmLMrtgKz0F3jppnpYX+sMKayFC8gxGhauhpFyAX/ziBQ7ytS4T1g8CnlHnolpZ/QSkjErAWd7+v0Z4j1pWDvW2dZDqakS0teNpYAMfnP4TzlSwah5JpzTcUL0l12i+ng2Tb/yvuvj2v/EcLxnIpf0AATsdn5eQwgeXILiVXrJucnEoN6RX5IMLf3z1WsCggn7FU5m30j5KwfclwcdnKbAAUTiUAg1HtH4aaSn32RUPYp1v3TlLR+085CZ96Wa1ryI8Ac/j4KLFYVAa1CBEe6zbwFIi4ir51sJSVeutEY/SqkJrl7L+Ct7SOYrhyiGPv0eR5cNDjmB+CTnMLD7AgR2S1pfd+eeg78APAP3kqiEwlJh6HvQVuzx5vWA6PG+YjbxAbTBpZr9un6whvtlgGHcIAWioedx2bNzvIE85EUN7gKhRbtLXpiyg9PhvwCV+YiWVMtrQ1VI9oogfDyV0ifdcqhT+4YWhPPJtS3REUmgnQ/HiPXHabZwVD2EhuEbpC/rCVB77Wwpwq7bW0xHqkHJixB4iUtfaYKA/cbtajKOPww/ofWBOBTtxmGPHqZRORBUCgW+hJbZml+wkrh33fGukft6xF6qtMHT8s1/WS2cHPIQDuCYf0qi+Ubx+NmLWIWAraHb58Mlc4JFWmxI1X3SWW4lrcGQaz8LVQ57Iode/yMCHEHMQ9hA9yrj03DUIA1hA5UDioErB2Osoff9ucNOEND57HnXjA6GuMEJW5YAUQjPNN7/5Y8GoNwwXCWEWN9NeMS5+o1J4U8C6S3+URTniXqLA0ac94NxFV1ZfCKCGV5yQbxoUCyyVh+Ga12h/t/z2Jzwh8/lZ72x6j//5dnW6riQXnsYfPwo9He9oghusOjSrZELTbgI2KthmKx
 w+CfrS61
 EtbWWiPw+vmQDH0dOFBsZz2oJ0GLMUssq0CIE5ZtRYKfu1pYYZ6DAe318bc5budgWSxXzKJFRs305OYopFpysWk9GnLcqEwRMuCb/QMm076yiUqkP2BcMMZnfNk+hswGiYZgFS4A73EJHYKZUF/D497kXhJlx4ESkTs39OI3SJBhy+JXV/RAqeWwLynYySTbPOFU3rIoeSfzOKPer6O+oOH9eKzTfOwA50st0Ces2A+yK/Id+01LS7q+6B7X+GaG8yWJdTLDHXfx90v7F6+RrQfA41vuJLHigBpTS8Q/8eM6LR3pImK23la0zILkCE9i0fIJM7CG38xXLOK2hUvwnMxztBc4Er4VX/hWWWNzOMRYEngC4BjUHpwq9FeP5OmVZzfNebid4DiQPTaQbENoSO9Bg7aTVVqrpkZ41RxBWEwYLtJgf0AI0yyJP15aVO6+iKoXuXs1eFovzXh0QO1tVMoCdXq10CkwAx5DijTXMFwq6kOieSvibSt0BlEMs9oeWs6eorzTlC94FD7YntiUrGxitXQBEMe+9r3qSHO3poh81MbHFdi8sO7JrkVM0ky3+mTKdMkw9dUTTOLao/JmzhEiwwiJtBEWFQo1QslVMnbG5w15nMcmehizTakOMZQzUibH7DAk69Z55PSgOU+Jun20yXXnYrXqxGy7IFW7zRCeheugiOnadZfdPWudW/+2CZJ6dc9QK3Fvatc30eXf6chCcDcd/RO402AZbNwoEuBeLri0sRIveNUHlVCX50l+pCwP01Z7vep7XcE+MGqzVHkQ9TF0unaps7QcvJm2szdC17L2G1x1RN9sZWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> As __mm_populate() uses __populate_vma_page_range(), it removed
> the last caller that passed a non-NULL locked argument to
> populate_vma_page_range().
> 
> All remaining callers pass NULL, so remove the argument and pass
> NULL directly to __populate_vma_page_range().
> 
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

