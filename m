Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91AC9606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G0pmytqB
Received: by kanga.kvack.org (Postfix)
	id 0FBCF6B05BF; Wed,  2 Dec 2026 16:04:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0109E6B05C2; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7CBC6B05BF; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8EBCC6B05C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:04:42 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C83EFA7FA6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:36 +0000 (UTC)
X-FDA: 85500271752.18.CCFA1E1
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf20.hostedemail.com (Postfix) with ESMTP id 11AA71C000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G0pmytqB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 34YcQawcKCJIx2wDzA92AA270.yA8749GJ-886Hwy6.AD2@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=34YcQawcKCJIx2wDzA92AA270.yA8749GJ-886Hwy6.AD2@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245475;
	b=H1qGY7iiELRpPgf7sXhnrzU1GNbdX/0U7RmrXpV10InJEnQ0Ip8JzCCgEhuwIQL3Ih+wi7
	jWSDmhUE5xFMm3BHcaNve8A+euJQ/MDHG1aDAOPfgEsSKkq97QAbZ+4fsUlXklPzJVWjRq
	AVQkLuArgVrwd3Gd+MycIVCSS50cpvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
	b=NFGOspSBiVuBLhrA3ouLScPpJafzgjREwcZiODsR1DWYWXNn3QqFBVz3jfnqyrcsvSC4GC
	CjCuRfzjXALRRpUQIVFH/ZUHGvsZb1NAofrafIYWDBSrChmNeqJOVqQ2LBLQ9OUIZBOmJa
	urbAHoTnqejB0ZNJKs/9d5KNyDBlxBA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G0pmytqB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 34YcQawcKCJIx2wDzA92AA270.yA8749GJ-886Hwy6.AD2@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=34YcQawcKCJIx2wDzA92AA270.yA8749GJ-886Hwy6.AD2@flex--bgardon.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c7f887ac6bso22877143b6e.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245474; x=1796850274; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=G0pmytqBD0hKbVnBtHNIcYsgU5FHvSiBQxXfQwyH0/J7298+WanrSg5Xf5B/rF8mqy
         mxiQqUMIUjYQw0/PYbHvjXRgQcDVboBhudY+9qJDTMSli4Eq+Ue+XpeZfKi1zuzhquLW
         fd3Aade/Boz0KFvCoO7M2kGgpXuIT689kw6qmL/CEQlE9SCJ5eXIYsmVszjzNEYkseA2
         Xn536cMg0cx70b9MnkXVnArYecFvMions5dwRHt7wkvxHbs+wP6RpeFUKmON8yDUVUxK
         lFekLXc2u7CzT59oydkUljjZcOt8zIJaGqDcARiDZUvP+FwAu6hjgJl1lK3z04ZuqIBj
         37JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245474; x=1796850274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yynFEPpgd57Ujfhsqg0BpItbqFTvBs8b3aTDo/3gw0=;
        b=oNBupx7yJdx0Fa5pw/y3uOVEgF4Xf2NSKjP42Y0cFMU8IElVyEWA1wEgC4cIXqn+1j
         3HTuLc6xBpgxWxcVTqGmIjyuLuZ4n3Fx1hYFCvbUD7/dmaSkgWXwD+tkuGSN+VXTNRoW
         rXDe+Ui0IpydmdrpDX2W9c/h4yAHK449yOjA/i9eIxosyRuoqt4dicT+xDYvh2PTGnzj
         Q/kGLWP1Tjh/Ip+/ZxnkIAhkWo8bsdj2TSoCtOfr723bcxsMUEcaxZXjhi8aYkN7I5oT
         rk/RtY+RTNSW56kNXWTh/R1YQG16ID9GyF3H+SJ1l8h3/nwjfdUH0kRmNlopbHjjoav5
         /PjA==
X-Forwarded-Encrypted: i=1; AL+hErGBzNklQKWCEbDJwQXc8wqqpw0jzecRsAdFIYb2tC+X3Ve9Vq4Z6I1332QUZ7G7QA7C7uApBkezNg==@kvack.org
X-Gm-Message-State: APuU4Z9eF4VcdXNUd5z6t84FiN7sOWFoMIrFbkWdAiVC64fNgSLcd451
	8zNw3fJt3kHKlcXgbPnQk1GZYysFZJhosU9/FZRsc2jjeGbtee4VgHZEgYi6a4hS3HI10ie7ApR
	AAD0AVFT4jA==
X-Received: from iouw21.prod.google.com ([2002:a05:6602:355:b0:9c3:a521:d29a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:22e0:10b0:4e6:db9c:9a7c
 with SMTP id 5614622812f47-57e62ffbb39mr17194557b6e.63.1796245473893; Wed, 02
 Dec 2026 13:04:33 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:59 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-10-bgardon@google.com>
Subject: [PATCH bpf-next v4 09/17] selftests/bpf: Enable CONFIG_PSI
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: 9cidy5ag5k9c55qfxfnikjx84i36raoo
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 11AA71C000D
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796245474-158353
X-HE-Meta: U2FsdGVkX1+hLXzd7NBNSe9O22zURx6GG7Mj8Diy+n6iG5SX/dVyx3Mqv/dbVLti0RpzPbr6BD5j4wmQs5Y2VF57SCzVa6DCRySITFtVe5pLTJ0Bhpc5sQMQQM5l4Iry4RyW8fdsonyDnUspAEh1ojzaKeD2I+p5Hf4XxrmJUGk4bVaQ4f1JmgcJZpOn4zDfuDBaZEecqyM9CUNxZFedAn+RiGv7AgA4O6u/TZ2Yi4RspTHFoe4MGKx/9aNBxxGH53EHp9Qv2+eLa+zjcBP69/u7xojoDBE+mGB3M9HEBWQY4vfzVEZS+YgxUXG2tQ7NsUubb1+rD7i9pQ6CHFJly5cs3g0UxPN9Ub+zrZl2teGTYAgyo7o2VF8vQwuG0evoLKTNuttSwFSmsQzfdGUzZZHTbF8/DC6SuT+sWuvbD6fgYAb0xxDNFA0IryrZ41ul2O2QcpqBe0WDsKJkk+SOCvyq6rCk0XG8Iwaq/48Q7RMv9XR1UewKcysMRMhZouYk1RIaWJ9Uc0DX5AMI7gRpD7NQybYTvPLOzSowCcSaMIy+h1dmlU8oUEjxKTz+RvrvVbreYv1i+RKAJbr/kgepks3vb6K4BHZA7W9gpHPpEHAm4yb7198FtHZ0eBA5lWYapvLAw0HS8sqk44VsYamER2b14VjMipX/qLDKgq6uciz+Wlt8kzu0XXDzSBt3QM2yA6BVTQBJldo9TLdslCTINBAVDRQygyz5emfH3X01M8mQM83CDga9fBTi5M6NxgNlgrTlthlK9qqboWpsqIYhk/OXnSRZI98vmRJb//oZGK5GHGvw8/kWp1qxhCMJ3lt6UYrnqX9gWYa8Z4VuQJttcoqO0UiibNFtSUuToTSl+rD3VZxjlVqDrETklZ2fAPXGEhH896boDtwMAHtxeoLuMEw34epoBa/2suPkLtgmoJGCmeavm602sqSbK4c8s3vGlO30dvP7Lr2Yze1VVGq
 b79WCYQG
 3TB50Hew7pRB6V6gDCo96w5oVWPzE0gBNcoiKhIcz39leCwiODo1Y5g0ZVlQcGr3hb3Lg2N1rvUoEg2smwXzd4eNM1LzGg4O+lvVX8zcFyGyDC+E535HgaXNFOOB7u6fmWzWD5DF/ad1WaFTx8b3p9Xw+/W04Sr/+FBf5y1MNQLrAVdHZTFHvb92LwqX/lBigK13lGb5VTyVcsBaUQp+o+m7dGVBLuCG4Ev6Qa5OPG9GkL/43jm1c9rJwu/t9HwYpRRwBojV4jvvGtfuCTIh7Hdu35NAutmGnnYVD9dtynG23a7xJejDrHZxURmfBD1DENSfEJVX+bF7M98QAbNZ4miuUapbdZNVyA9f6iXKmU+JO3AdBiYgIwAh6GIdZkx+eMtEsIt+E6w+pz4eA+knCWe3a/4kVYA5p+sRbcuXn2XgYA3fgNrV6qBy/VWz/pdUKqicI/EXT6vIe8b97P2yCGsTVB6r3WWEQPlimiOwahuXMMJYURMvq/FED8K5HYFk0OWG/lgSNgD8zuzQv14olm2lJi+n6JhFfPN217kPSLA99kgSx9CS7vxTowPCgVxWElf1gRmeVBeGEMs8YDq8yyjOejlBh/ilp18wohYIBbImL8inirqUQlE/uh1Cf14bqga8vK45rnHEz++hvyc3bgbXtvUrV23HmtaTgDGa6u42XhWta2/ZzA7kh51jYRJPbm9gRDNTf+2ombldC2x9bYnXveC+mtHGMwFxF06ZTK8p237oDbkM3Qw9uSilc99Y4qFfdSgYQxDa/0zShcuIGzN5+w0I7AbkUWC4ttA3PuDwWC12TPCgJ9zKZbVbpWS6830No6Pli9aDGBTBoIGeiWNLI8i/eJLczFYfDGXkELMsSKBSCcIrQZVmKCByg4RScSHmHlDpn9WT6XS9Mw9IfW/nLGF+181h26MggGwqzS0aUMAIcrrTyPdFNNmtymXutw57n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/

 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..36651bf5533c 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -121,6 +121,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.56.1.911.g883d8bcb20-goog


