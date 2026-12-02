Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45F06606A680
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CNRVIO86
Received: by kanga.kvack.org (Postfix)
	id 248DB6B05B6; Wed,  2 Dec 2026 17:22:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D35C6B05B7; Wed,  2 Dec 2026 17:22:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09A186B05B8; Wed,  2 Dec 2026 17:22:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AC0AF6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:22:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 280A01204F9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:22:51 +0000 (UTC)
X-FDA: 85500468942.19.96FCDD6
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	by imf12.hostedemail.com (Postfix) with ESMTP id 646454000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CNRVIO86;
	spf=pass (imf12.hostedemail.com: domain of 3N5oQawkKCA4ozwqs5Cvzu22uzs.q20zw18B-00y9oqy.25u@flex--aliceryhl.bounces.google.com designates 209.85.221.69 as permitted sender) smtp.mailfrom=3N5oQawkKCA4ozwqs5Cvzu22uzs.q20zw18B-00y9oqy.25u@flex--aliceryhl.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796250169;
	b=bndaDw5V/oCH4l4fzXta0qVUDg5rVQ2a05xguQQ1qyKB+adzOFK4Pn2oCjXuyjfg3NWV83
	5PHKGv62SDxTIphT+P58rNb/v6EdsYiUUzuMDHMQ0YrHrFD76Xns4cwNlZTmKriP9emuZ6
	LIrSS2DZbJFHZr88ju8ra+k6Kjidujw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796250169;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
	b=LMziDRQNAJGXhzki4Viwa6Ik2fjkLWj5Afy5V/0l64dWLPerDMGIIPC6rRjLQapZ6pbhg2
	cxU/VCH9CtzjdknJMxf/D7ZunGrMjhTeqcjAQCk/QI+/6mVMbPl82z+3U6BXNhIDErOTzr
	QSOeSW7Ti4XXJtV3X+o+umQTLuoBz4c=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CNRVIO86;
	spf=pass (imf12.hostedemail.com: domain of 3N5oQawkKCA4ozwqs5Cvzu22uzs.q20zw18B-00y9oqy.25u@flex--aliceryhl.bounces.google.com designates 209.85.221.69 as permitted sender) smtp.mailfrom=3N5oQawkKCA4ozwqs5Cvzu22uzs.q20zw18B-00y9oqy.25u@flex--aliceryhl.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a68703d177so6724146f8f.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796250168; x=1796854968; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
        b=CNRVIO861WN39KNTAF7qJ0u0OfhtxhmWUA6zZqP762Zqj9oN/UvU04IMCilwJa9FQ7
         05r35dK7ZFCBRRJRdwFe2xi7uJc1s6c9qYfu4zZ79PBbj2ihruhqcYN1iEGfxvoG4bCQ
         KcSq7ERnoBZgwKPH3scY5nJnXU/HqmGQNGMmsl0Yf/uAhwSohcRXwhQ5GuY5LN4AtXpj
         5uKE8TJ6RZfGwYf4qeYzg7SGT8rkoWNQu3ZHTquPVwoV8eHFF/MLV7rdHdKBKR5FqGWc
         aqQ0rT7wfu3qvNqA9pz5h9tgEIheB4z1aMVLXoS8L9/tyIHAwPLaEVLRjQW32jJ5WPao
         V5rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250168; x=1796854968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=myldf61y7RJwSxRFVaDN/H6DBgJO9zlYrAoK4GEQdQc=;
        b=lSfaawMe5Aij6XxTnrUVJVwXQKT7OO2bJlG1lPs1Y+euYHMRiS8vlDjEEOnpPGl0LB
         UJN+y8RUrA8gLXoTJGu11fvYaBBjOl/DRkasl20ql+0acQl5JH8ozwrmignVlNSf/duy
         C0VBUMHrlD8QCq1oUZsMU3ExRR295PtREPv4UdgJJInXMWrWqXPXtk5g4z8AM3vPjvvV
         xfDCUJddmZTSm0RQZuhQ4NFRFxS3GAX/Y+MImZrG/aZi10EEIXp73e5NpMNa44oL9FD2
         TxXC0hO/vUnnpDfPJKhZI+12sC99PP4jwb6nS2OkPBra5OTwQj91rLauCbrW9QZsRfmF
         nXJg==
X-Forwarded-Encrypted: i=1; AL+hErGWPFf6jXDryLzVe9kabTIdzY0BkhB8p1udNkGmQHCKInLXC98vrz03XHAYDj/3e7tlW2MqVewsew==@kvack.org
X-Gm-Message-State: APuU4Z8FMIX8ZhJnOWsYET2uoGef8rAG/Wdo3ATi/0Hyqe1AgdWAzenu
	1oP7kjVpBfcpCgmWTwH35cqvORmgTuzxcP4gOqJx54SIlmUanfue54tUndT/CEDkBjydkrpt/Tb
	aAJjwUnX5XzL4k+rI9A==
X-Received: from wrmt15.prod.google.com ([2002:adf:e44f:0:b0:4a3:da3d:b9a6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4abb4c7ac1dmr95714269f8f.46.1796250167516;
 Wed, 02 Dec 2026 14:22:47 -0800 (PST)
Date: Wed,  2 Dec 2026 22:22:46 +0000
In-Reply-To: <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261127224928.1511382-1-xinmengs@nvidia.com> <20261127224928.1511382-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202222246.1094722-1-aliceryhl@google.com>
Subject: Re: [PATCH v4 2/5] rust: mm: add VmaRef::size() and VmaRef::pgoff()
From: Alice Ryhl <aliceryhl@google.com>
To: Simon Song <xinmengs@nvidia.com>
Cc: Alice Ryhl <aliceryhl@google.com>, dakr@kernel.org, acourbot@nvidia.com, 
	kvm@vger.kernel.org, rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, tmgross@umich.edu, 
	jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, 
	kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, 
	kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org, 
	zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, 
	jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 1oq5mf7fm3i4e6f3en1aezoefp7o1ucx
X-Rspamd-Queue-Id: 646454000B
X-HE-Tag: 1796250169-367202
X-HE-Meta: U2FsdGVkX19WWiUxe2ffcSnRYop7ebgsQjgl+w0UpttU+tRzqIgGLByzGSUds4jlSaWuqdBhKCpU6zNfMT7yajqpD6iXhfxE57wSfEnvZrVz7u3Nhfyz4eQ7WeaUiHKyGePhJpkaTEmcq1gr/NJFemrDLdaVrbqETJ195oXcq8i4fkarn9cZLnqFxmVyHNq2/KNZYExvyz5qZwX+D77arugbAYCAW6otZN1gLZL/WJg5ix0R9DL5DQH6yKA6LfrhN31cPlodoZN5+iMjahZ2zqUR390edZj9jR5gsaZRffvJJoMxjIcN8oP+IE30AyPHjMkdT7LJbk3t4Y6nvknUW4WTQSZAdffmXxRubZNx/yNIeroD5AO2NWJxxkY/KbC3iiqVUUMGEbym/UVxZEba/zbvvLbgS2HzjTodcwRBsQVm1iHQ2gnXRYcUxG4Wbd5zKRPq0hSfUF33lZ6+A2LabFA1q59Ivk+IRsS0vnP00tiUH05ciL5bqm3dlpNPebFJMSp0pqpqJdSYJ9TVf9Fbdn4DMwHRSkxj7/CejvppxJfilYF07lJqAt7LrXRn2+agMBGcWZnUf7DDs2XSYnt5jG66DVU44QFO/brAb81eBFOqkMMSHQuabKQJAloRvkeHAz0Z8WP8AobNUUzCkR8VBgyMv5xoGyFlXPImBFdjL11J3P8k2KBlppWy1LGQnrkaeoDp0w13tKLApID3yrFk+LpMVb1eTtBvsVcYopC/DsAeBkcQaWFhgiiBWUSyOrTecIG8UFh+ogPI7l1YtjjrGkupZTluYKdzCmgBCpjZsn+YA9DDfKJ8xeQMo47QYIK0Q1U+XpipvOeC61+wD+cDBuzblXg/l8HbIOl2tEeL/BEzyFPDyeVQhY0ZMbKdBwYDuulTWyCMTqs8ZKSInSLJH9gRjJm9C1dIib0I70ZaSlggU7FUeA7FRx9o1YOSc8Ib/kxtJixEDWw8VS2GIyw
 LTRZOJD/
 fBIoqsDISat9g48djmDO6qo6BGGvfs0IkD0JnQwfOnDCcx9AOLbZ1e8yEvgt4KPoRB2dqSkaGm5SSLA4w67oYVHCH4Ai0emCGuWeFS7efbl8EVUrOdlm71OvJGO2mUjncWifxeLjyhzUuUQUY3PwYRfLF/GuBCsB5JdPGAz4RNyBHp0LpDoA+b9Jr3p0UvEkVg/1NiE+agQI+HAeGtMutG6vV3qkRrIBOBFv6RBxapVtPo+BOGaBuu7C9G3mfewn8suLjMR2jDHy7ZDdxsG3Ri97n7MEosQNevmb1sKcpxg7/rIse4iyyNg3JY00QNJ9u+mlP9/AyuNU9COBkzyc/QvEyX4V87RC5JrjGJZcuJETHbNeFYdWCIs5OuzXQ3rMJug/xqbM5+7+5ZYJJjeKsQNcAJwfys4Q1wXoXqCdjuiCDypyO3bevfS9hiJ+zwjHdONAuNPQsGqv+cC4ywSBFMD4RSERVpnQyLa05H33ccP3FOjSr4VUMGyESCa7p1Tp+La/15fKmD2EZslUrVVxEW5RtkeY1f7w5pAImbWeLQKH7Q0smNkE5jrUMrZYm7h/XxmhgYZFqhVl+bfJSVz/XFQOA2o9F+AzGM6yhYVhU9T1o4hACx7+9TVUADqusSzhCChd+o21S/5LQM4wucbHASH6PIGyPTqxmdfJvybpSvPjFolzwTkMZqtzKCajgDJ6Qw6QSuAfrEXCuQPcGFvUFaJFmB28rJto6ICbZ8ifVNG4DMCJBRmeAxIQ1ykoO1t9gGpZwoUwO9YqR3311s6ah3e2RL1GyJTOGqwMSvrNtfiFMh+PE0KMhzGeeX0gKYGfUTbLOjEnw2Q6qm60WgPyuPuAxFrJ11xMkOwuwRiotlzykQZg3vKSgGYmcvsCY4baKO/ZYDl+Jvxuat9pEtZ5mrcDwMb1slBN9cfib46hCuoil674YYhcaYKpIcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 02:49:14PM -0800, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Looks good to me!

Acked-by: Alice Ryhl <aliceryhl@google.com>

Alice

