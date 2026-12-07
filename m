Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EC1A606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YOAwUCwv
Received: by kanga.kvack.org (Postfix)
	id 253596B05D0; Mon,  7 Dec 2026 09:43:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 204226B05D1; Mon,  7 Dec 2026 09:43:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 119D16B05D2; Mon,  7 Dec 2026 09:43:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E39656B05D0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6DCEE1408FC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:50 +0000 (UTC)
X-FDA: 85517456220.04.AA81A8C
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf04.hostedemail.com (Postfix) with ESMTP id A11CF4000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YOAwUCwv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3I8YWawsKCGoacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3I8YWawsKCGoacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654628;
	b=DtdXqLFueHgzqyCOjY32ptrv7sn9LeU0uXwhzP+FNNTfNGXL0jQpHms/LaeCjjHvCpqFyy
	cpbOW2E8+SGpxcn712wrA28XmhOri55ipkt+ijHwA5NCY3Ja+3pUcOAFFfHmJwV82aeT4G
	kpPCSeB2R/hmtBZ1F3NSgqCMmxUuiVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
	b=gVRC7oE8zQCRiQSzH1iAtRyFDxzt84SqLnVPUPpukkD9HuvfbsK5pmjsMoBilpDU/DZBcM
	z1N1/nGxHhdTyVKVd6ozmKwTqpcxmunGhmDTzl92PQPnBzCJY2r+XzYEQD6PHgVlkjzk7m
	NTyzjc9LGlPOGldCIY50Ko0pqEkj0No=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YOAwUCwv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3I8YWawsKCGoacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3I8YWawsKCGoacaMMVLZIVJOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--suseendranb.bounces.google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so3448538a91.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654627; x=1797259427; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
        b=YOAwUCwvqWszPNQzCryqvSQUWAUNjUu2+sdhPVsj2z0Z5lVKItP+HW/7d/w3PITtYP
         pNZWhSoKs2Jxaye7SULHioLZpMeHgvZWPPPn4iHT08YnzcfI+SmuPL4HFzHb8HIW+lcH
         SnEUtwfEF9gcpecOa9a2jrlHYSC1Ml7hSFPQX8seUqUcZemc5enbVkE5wIjCQoKGOwac
         +NE57OtyqT1T64bfz2vJE1FYwJWqKuvWJTmijtUoeRPDFBBNKo/m5XT50lVlDl6W7Kg3
         pBvR3f8tgQZMOPl5eUMom9LYb0yVrEc3gpI8zzWsrqj80hpd/CoOnQJEZ71n44lrWw9C
         aShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654627; x=1797259427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
        b=Tke69/vGTar3wLCUK/XQ6y70yO2V+1R/64Ba9uwucBaqE5Kll/k8B9+YX+31FUkfUX
         lTypBhIPgn8/ueJoXO/DMGS5t4uuQ74KrCwGEwjR+3V9rraDQrE53pSuaK/AHmvuQwdT
         NN/UmSFD44BFkH5r3cc8EH8cMXAdh137tOQvSIt6r/RFic2fM/eNJwY6Y7FinEiSsTDw
         0RjESz27TunosLtZWNefJwZDW+epUmEgB+bP+Imic+QA/zmvPLiBqkhkXOOqZRhEccvx
         eS8pm8F+fpwKTNEVOnA0Ri0RCBD1ULtwrDk78qSWnr7AowYPI53Aj3mgepjknJhkxIVj
         E04A==
X-Forwarded-Encrypted: i=1; AL+hErEcutAjIbt4rqMOni/hcgoO05oHS/LMRBRRIY89kSQ5arH3NPltYYj3BrJ0kzjaAs/0RZugLt67SQ==@kvack.org
X-Gm-Message-State: AB4q+uHj9RxqDlg+DnXiBlhH3fbQRwKk7h1nSTWcRiIfpDx4vK8MIF4W
	xUtM4WK8Q+cJ9cS/vFMBnWt0wUay2PRYfQ7JRnDW5We9rl6ypZ6mRIS+DTVgQCfYBVpBAgcVfxL
	5lRWIuArXvCo26TCGUOkug1IiVA==
X-Received: from pjbdj16.prod.google.com ([2002:a17:90a:d2d0:b0:3b4:1549:36a6])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1e42:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b5e06538b0mr9493334a91.32.1796654627340;
 Mon, 07 Dec 2026 06:43:47 -0800 (PST)
Date: Mon,  7 Dec 2026 14:43:40 +0000
In-Reply-To: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1796592593.git.chris@chrisdown.name> <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144342.2088734-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range search
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, Tarun Sahu <tarunsahu@google.com>, 
	Samiullah Khawaja <skhawaja@google.com>, Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com, 
	linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: qraoi8mrsstfyf1gm8whwzie6s6dhdub
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A11CF4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796654628-335177
X-HE-Meta: U2FsdGVkX1+dCoBugQiYnIfC6b7xnJe6vs3X/E5IOC8JcyR8z6Jdvl8ndjX5DSCjqJSIta/8LXtewtfIjP8/ui35M5QHdSGAlC+wgdnKgElWgsVNIEtHeQk2uLlO5SehZXyZWNJWrmiU1gUAmk4/DGTmSyyY/TJdk9xacAARvQhlvyAdnD/zsAWGjx+hGZRspKMP69/RMtTsvmqrIiH/TH3wcfABzvT+TM5M7q2n7l/hqyShCfqFukk1yfeHBglSkK1kH9sEhZTv3GWXzm/eFPXE+GWu4vF8LKzQIfsHLgd6l3ITnq85jNdgEcJcGCUgDD91k0FfTsbHCgAfEQJfYREGsqfE5i94RXmwBRBH2ICocOZAtk85jkw7Bqn5KybCO0eN1C5to6LI83BIiutGhlKnvfRk/FkS/gJH4s3Uc7Ntx+fZ0dR5/QvzAZtDdaD7d4H4214OgQ9BV8qdozFcgqXIFyWIcwe2h+c7Xetgc/QDAGUbsWd6XS1coPfQHcEt53j6qsHNaleVa/bT04+U3LSSLk2tWfRZYWD6e+l7/HvJjLa2EPWEFz0i1N2XNdtw5/xkXF2ZD6euVjuoM6Fxf86xpyKWEgDQNjZveBnBI3oMu47IwVNXuM6XSedmJAxh0llMBvwZF53Qf259sMdFXcTulNETy2L2sfY6lWuRIaiFZYsv+nFVRYcaPjWQSItdNj8J7D++DNlkLf5d9m3j9ww68BndEV7wclnD1y2wXRD/xkamoYPVfGFG3NDd0aMdkKlu0GhkWuBMB3zIHR84RqSQbG85rHkVn1WEkcua5DLJ5rF0hG1znuh0WG92p3fJIuBRnrZFSlb+WCRt3o7s84ymxXgiSX8DMtzBNteELiS6sLjFi45KQ9v4am+NEVILkdOVhgdbLKgsCv2C8WCeWALKv5+MJLM7FEFgPQbLcoDt6S7aNd9suC04kkyTclbcVd6+QHs+Zvh1soisULb
 ag96gga+
 G93JBCSytnAX1S85NpObrtTeZ94wjLv1ndjOtZOFxV1ZbN8ZTjobHqMgjjQzZT5fiZA7J+7635OqQ0qSJ4xvHqff71bJPTq1PE7aI3//g01Bg8lt4EvcttdbvLwX7UTe3hqlhCFCfixtYPHhAO+lJ0I1874sX4fRyeIQqYSWs3MzrDGdahBeMta8nc9udCRZ+YLK7idt38rYSube62wb7l1hx11dQmKuGsfT5wdLhnuZT2pFBBeu76flwI1wvB5ElPDYQXG2+AblDuDviack1pAwIS6z2GwOJMle9AMkkmQTDSJAhEUtJDlLqAnfu38yejhX7ljq2C2LWIajqqfL/CZr+PhzvWig9Mddwjn0jrhAq3y8VYwDg3GyzrQfa7LxhfpYoRRAe0R2eraVPmKicG/XlKYIME2rzJhg2IzcXqYEoVa6KNkZ6XDNaqLnW0/WzDunta/IREvePGMxZW5WKf1AyBHZu2YyYW5YXmbvLiNPk4/v2A7JLpxfTtflR1OgH2tNA0osN6/JvfQh61IVNTexddvgTXVqtmSGmlXj27l6cCdwP36q9Bjk6Li9TxNkX2pz53uvu9p1Ju9WL+cDenW4bvG0o+FXsRfAlzwwTMVjYAMXi2ld4iJCrSvBWn/AD0cNWFsmKbfgPiwfWYrlqdrYxIjESQZTTv8ypef0ikrxUXazrKdiJtXZqOyQqYCEtLl9gAc/zpM0valCISsoswFAPPZVUm0m8JD8KUc1Du2YJUB+LJkBQxd/65iUQKmRvGIipMB1AEDMPHsbOVtZd5W1DM555T7mrS9PxfFGebJUG41Wp+zlF62N76i57NCzH7VQcj/5lXbyEiDIVU0AQ3OybSyhmpwOzUPwH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thank you for picking this up and keeping the authorship credit.
The change matches what I had after addressing your comments. Happy for
you to carry it in this series.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>

Thanks,
Suseendran

