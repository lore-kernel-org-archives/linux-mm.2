Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BC9A606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 12:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDU0gbBp
Received: by kanga.kvack.org (Postfix)
	id B64856B00EF; Sat,  2 Jan 2027 07:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B156E6B05B1; Sat,  2 Jan 2027 07:38:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A04436B05B2; Sat,  2 Jan 2027 07:38:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F86A6B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:38:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2EFB91A0598
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:38:01 +0000 (UTC)
X-FDA: 85611487962.10.3A3AF34
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5614A180002
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:37:59 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uDU0gbBp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ahmedsabri85@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=ahmedsabri85@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798893479;
	b=uzLzNdDm1y3xMadYPMd2z50KcUFsP+d8yo/H1y/jKG/bK9W+C7lRjY/dmk+eMa0U/giBhA
	ra05S4R4+LGQn/2mlJnsrCMK8BDs29fmsvsG1qE1j9qx+H4yXhFgu13khe3t7P6Zbr3/Jb
	gx86dF/5gk71Tpk5A8xN5OMzegDIv5Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798893479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
	b=YQ7r2Iclod6Jh7Lqh3zUj4xGzY1ZBB4V7QLCTO/diBHmMBKuCwZ1WhgPZtIqWjjLxMjxAa
	kI+5d+E0ZVoilnnSHJm0yO4Shy0phEywGlgHkjqYA0JJKrhA4R5lXOv9lPCYGpvUFQu8Vr
	L1o8yJE68SUHyxHR4jqDoFuZf4NXzgA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uDU0gbBp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ahmedsabri85@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=ahmedsabri85@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so59566905e9.1
        for <linux-mm@kvack.org>; Sat, 02 Jan 2027 04:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893478; x=1799498278; darn=kvack.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=uDU0gbBp62eIi/HvXlAaWcAuOofzuRfcjZIGw+ZIKVO2Q0V5DdPv9Q+BNNykF4yoQr
         ptzRWMcmxtbyLC5KyN42Mrtwg4nnFxZ7hmxGAuDV3ce43ogol+MeR4o3PpJYnglcYbhM
         Sm2CP48X3lFznwGLtEYZ+hlgyaz1nYjtvxvHHFEHX6tn/CwJ58wjeGupANoQvGXgRt6u
         5p6EPR0jnc5qbyzNyDFP7MNCNMHShR4ZYW+QXTYYthnCfKPu5tD3ita/hD4jjXgh67Up
         5PsJcfG+ZxtVR7li0vgfGeVYB81c1BkNhymQibcArKk11pPFmoM6YVoVMCtuBuWGseEF
         Y9MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893478; x=1799498278;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=VgmkMrLvbF2wzxD2lLgNO9wuvQ9N8ssJuytyOlcN53jwNVUmEBh+T8TGIeUAaRKGwM
         kwIP2ar89rJFwNSmNLE/jAWHRX3mXJRR5MlJJKihGbC3gQjd9T0wTHUAmUn6ez4bUcEK
         dt6vpnP9ul6XnnavqTZyJ3rXEmwYM6P+O9FQmrQzGfmS6eTEqDfAtEi6/u0v7lQEuvm1
         UZhRdJXHNG+RwvYsUfgz4eKPawCZFpTdrB/fFH3CF6x7wcIkX6Svcvv2BND//0Ju32Yr
         +dXWdq+3R5HLKuTWuOG97G2bfdLcS3tQyVzZWuSNRfe7mVGbmXaAejAz0/e7uTg7PM4t
         9aeQ==
X-Forwarded-Encrypted: i=1; AL+hErHctn820YwSP2f8qZjMb3E2KzAQ9atyPzNp717Trzk7wPrh57kwQYgf7t/JRh+Th4iDSG4fh+8vZw==@kvack.org
X-Gm-Message-State: AB4q+uGXeI/bfnkeDe9utVceWDAtZ9oNgVFohDPqbywSSsAvlPMH9CUy
	O3ineN2PabJHt7sSSOPNBMGCagTiDEii2Xtn0HguTZJ4pwQGCTtK8YwA
X-Gm-Gg: AZFdTZd1/le+MfT1sTWJrYjw7RPEXXMwsoVgXn7ZP+Cjw0a+/AU2rBohYAKWVXq5Nk2
	uylKjr7Zl/vK9NvdxsFSWePYiL1VKsfFgcHdBMlr80Dj6mgS61KzV2m81vURH9SxxoTj3x4L2Nt
	CaAFKv0C1a3Fqpyexh2bxA9LoMi6na063BSpQLVZ3mDfWO+UDjyI6wP11oQoMmoNVPIWZCksQ9j
	jRMJS2mYkMyGEZOChUX6gysQLgDusz1R2ntocCrUGKt6wvh3OaHNcpMG4rU1ghLQnhmJMszwU0B
	qDFyAKknFjRnQpDNVLG4eT6G+HndkZoGJaVUOf8m50vku7/w2pzM62EUZ0k0k/MikLh5Q7QUlE7
	kdUVVRH+6S2dIbKg173/6dgdZa45Wb4yWGTwKMNno3Zb+bnnXaS+mrcsanH/i56DOPEwa1Sk2nA
	Jgk1fz+JqMGgNrYeC6MGacaZ5VdfV1UqamPXXowjobHzvMOWMWFzCSyq6cukQ5m6w+qQKLhS+rw
	TOKBQ/IJrU+ZFvNbX1GaAJlKQqckg96VuZ6yZmyHI2e0VmSoRI5+uEgcKryzEg7jJ34XGqKqTtM
	hSAg9KQx9+eenIQaFNiRObME77PJjBYvmxSsThR94Kjx87m/GqIIjk92OOXZASPkIH6X7PEw3rV
	VOg6cobSh1DNKcoAZpDZckAt+dbvhpMIeJ1RsQREsD+xL9smAoUV+fygUyaiK5gvUpQ==
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr380114345e9.26.1798893477747;
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
Received: from [127.0.1.1] ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm174181825e9.3.2027.01.02.04.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: sashiko-reviews@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Daniel Micay <danielmicay@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Sat, 02 Jan 2027 12:37:57 -0000
Message-ID: <179889347702.3847910.17073204027531256879@gmail.com>
In-Reply-To: <sashiko-outbox-295342@kernel.org>
References: <20270101110511.2901389-1-ahmedsabri85@gmail.com> <sashiko-outbox-295342@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 5614A180002
X-Stat-Signature: du6sns5wyknwfiso8gn893yoarbr3y3g
X-Rspam-User:
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798893479-494834
X-HE-Meta: U2FsdGVkX1/wu5RYlmI4CHCxHL33qbEhwL5vyHw0A1jjVxtisik2KGC+OfdOYVbsvBSLeooG1trZg2M1wjNx9RQuu7klRccLKHbUB7mnzcE51PKeHaL2AGusFZUQ3CIMbzmTO9xhnoWoUfHdrJzNj9KdOhxKqhN2WCidfcjEjw+oEQduBiaJPVkSMKhgOIiiFvIzJ0PDhyB5bLDYn4afSJjSqlezATB7GqExhBQX0sd73EptRZG+TcO+VUnqYEfzIqAyEp7dUyJNAkHugqnj7bxuDOM1wBfQTylXCMZwNPwl3mySP9mMrq1NiR5yLFet/p6q5IFM9ow9FFaH5xxn85s95NoefQNLFjWelHlekHjtbW4GvaXyjXl3XxwEk+KCfDDUcslPgXd+x34XGL1pLztXp+k3rvHDlmKA7ayoQ9F/RW6DP68T8WdSU2YgZ1qGLy8YyLdQWBKvixreuI8az2QxSPPlPSmWV6cFAdeeAIUYdLoFMolG4Y9OejJZPcnCBdudFS0R0nqKtYvMj3DogMJjQKIzHrfbxxqd/jFal5zvM9dQHq61kE9rh5oC+z2pS/Rkudu4EPeD2GikYuZ7LaUrIo8Ow5zM6R2bdy5GeuUajhbKPAyMN0UsmqniM5IJJk6KVo4Un6uirE0CF+G/wtFPq2dUqBxhEE/dIG18P0S/YQl78SiBfTtC4W5/c+4+SVFYqa0jxh9KXoBpCapUpxrylMEpLApYbZQYLACv0OYHWvXdBiCBajO9bnMMntzv+cbumqBYbPnlPcBTo+IGdY/axHB4dxzLDjV17h3/MvE2o9KwNYVCrQ5EAVks++/Iq9GyibPn7PwtN+Jlyuhec4MKOsfz5nc692DhMZlI/T606PbQJmdgTUQA3NTlocRCxQubpoh3tjjoPG1MmNE42Kwsm94Nb34jvar2ptOeNHu7deJBaGVJUJzzRyxjdCVCGFxx0zFXYebQQJbdxqQ
 zZeGcwaR
 xDdCPt2fd2JgtrxXNxImfj8ruXs1kdKTHQda4HaqW7MMa9thj9aP48JSNFT+V+A69+hxzMSV1T/pRNwkYKeX/nc8wWJyeR7S4ODY2PBWGVELA/4xMCgE5MFD7VsIFCwY+7xMh+86DZbuwP+S0xEFBMdE6jk6zcbgPo3O4qO2SxnE6Fi+OQgSD6r44MMIbckgdBViGIpisf2g/VRvmB757lz0Cq5eaZ2BKSWc7g4a9nGwgIFAot4jZ2xdbozesqFlnXYz5IgmBee7ijcNuU3JHGd/y8+q7YhhgxwWnw6DHHD+8JhGXEApR+91S1dJ6DOKV660MYhzgutkvgqYjwoe0a/GWh5AMXxeOpEs2AlMivfbDXlmCRuLRar/iMM9+b1U89/HX8fFt2qNIQS84BA8QAOtAwnVJu++HtS+E3h+b8rf7CgxJdSeW2TFQb5iavrVQv8mQ75y7EXw2EsxxtXeH4pAW4nAqwp6YYhXG6DOhBurpDmz/D5R2Fe64EdoXc+ulSopThkCeqbw+iQWV8J7qRtWoYrwjuJ/IPPUdqtqkJI8XsZHgF2bmqMadTvCfOKEejbzbqmFUVUelYNHe5OyjWq5M2izXlNLsD7WJZpS+uf865EiW+1+fyd1Y2ly9zTjnnF0CFv+T/ZHEFEZRp4Bk++eqGEpIKjDL19g21ucfRgc1FELfW2YeG4tzxltjfnVA4sP5XW2NZMmLpZGhBxsM0MD5hT0jAIFFIhhRaumTxJjIrwDShf7xvXpaiO+pvWWQzZZP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. Both points are correct.

v2 will read the sysctl with READ_ONCE().

The double read is the case described under "Not addressed" in the patch.
Only root can write this sysctl. If it is raised during an exec, the stack
of that one program can start below the gap reserved for it, so it may have
less room to grow. It does not overlap another mapping.

Catalin, Will: is READ_ONCE() plus a comment enough for v2, or do you
prefer that arm64 saves the value once per exec in mm_context_t? That is a
small change inside arch/arm64.

An AI assistant (Claude) helped to write this reply.

