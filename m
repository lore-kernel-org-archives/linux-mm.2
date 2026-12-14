Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03DC3606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQJmj5NY
Received: by kanga.kvack.org (Postfix)
	id 0EDBF6B05B3; Mon, 14 Dec 2026 12:40:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CBC76B05B5; Mon, 14 Dec 2026 12:40:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECEE36B05B6; Mon, 14 Dec 2026 12:40:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 303E46B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:40:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 810BF4048C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:40:23 +0000 (UTC)
X-FDA: 85543302726.03.77FF524
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf04.hostedemail.com (Postfix) with ESMTP id A0A544000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:40:21 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oQJmj5NY;
	spf=pass (imf04.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797270021;
	b=gBiEXLn2q8dfrFKnZChvG98AbKK23YKmNUYDFkkE0A/TWrdn/CA6TJjmXTDltY+c+I/C2h
	SeaRro9xP9lvYOggHMmljkjtb1eg8Uv/3FNtxZJLX4CLEIfjxrATx/y30caDwE4i33T0Bj
	FoS9SIif20/XXx0blwL7Keozh5hvG9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797270021;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
	b=4NUSkDqcSmX5jciMgyRzo23A6FXptQyp4OHkit08medEgmh/49OE6tIgWBNiyBEARDxRmf
	xqShpBm8T2d0FhLbRSJBsVBbmmHwN9e18natOY3PyMKePl/61iOR+IYNsqskC8DioKnttA
	gf3UcDsEK4EDrAwL5aDbrAZLht/NdsU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oQJmj5NY;
	spf=pass (imf04.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so269727eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270020; x=1797874820; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
        b=oQJmj5NY2ixI+F8ovWuJ3j7rRa0E/rdjyF00L/3Wt1SjvPssXH4ALJWHEIhVmntHOj
         8do+UZMEjfbPKmU/T768xXn5GV4BuEfGlGZwoOG1Jqh7NPMuW43xoCiMqIWXSFAF9VHs
         IbKhNalsW5OfUd/MO9aUBTMWKMgi80j2nb3AbI2oj+y44uPobqdDqZEOUuQtP/DwSERj
         uJx5VZ7sakeidtqZ3Pib1VTc2KqvxMbGZJCyjWJY5k8i3fnyTqNzsq7CHZT9wxtjm2hc
         NDavOH1f1ZBVnAxZENDJicmBU4xxHL/Vijzf11WcEk4ifntorUrvM2XyS7tEtFv+ILSo
         JmFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270020; x=1797874820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
        b=RXaaZQhCQeT/Vx++4O2pVg/ozk1o9V77Jxh7ppW37L3nXh5/J7ZGLWmhU77QcqsYk4
         RmouRHfXP5ZL/EMFugDzs9FsxMMowKIqHOmjVbXKoTl+TxovttvLQob2ZDfi+oX9eQwW
         8Yb3V5ZLqsnQYJ0LJOj8kVMQEhgH8qaBPdqkEm+lgEPTlp+peAEKY7llnKqBq+zxqmit
         ASfmkrCoWOImfzGaEhtx/mXaPe9NMtfCvBQwoYVkHuqxYFTCMUrM39UXB3FMASzEWemO
         708nk7a/GJtnyGwNhtcUUyzRMVocQCMOsnT5/nA/KdWRGLoUc16E1m4a4IbtmzlaLEPA
         6q2w==
X-Forwarded-Encrypted: i=1; AL+hErFs2tSI+J4QDxc2yP9QxmEoXJD8PlrekxcjjQAdTkiFXwHofMZwr6idWGqWIU9G58CbRBgdbtJGcA==@kvack.org
X-Gm-Message-State: AB4q+uEl6AOYHqC/KLx18PtrbEflMO+aRVqPOSL0hdsIbaO5AtJjFJvp
	CW6x9AdDsnfWZVJ3RI8Cb4cqhr01NqmkAWEEdwwFQVZxEanbfHfwkBLK
X-Gm-Gg: AZFdTZe630DgOkuZrQcnU4WLOuXOqF7teKE7qvKThqfPa4XrIJbAKb2SSZsBnk9ESp6
	TSmY5G/aIWA3uLdL6ZCmqdxtZQlWeFhsLl1YEpkHDkXE93Pk2iYE2SZb/5fKKPLxhQQXNIUxYo4
	UgeJzC8Y5RCmaLa7eA2NzV5AUZE9C/6la8TpEQAMCjoX78QDFo0ZMrv4izxP1N8RjccZchGbKrd
	3DbSj1fHRgw5zJb0/ykCKwf+bA8BewMxkrvHYDkrplHPvNvGsTIrvgju3wTc+WQI05pVetBeJgx
	swhd1Wx2+E8QvqCJuJDeq/IwztFLfnblR6Ui2GU6dOA1P6woCF1iKk5sZNDSTTlPAUda+N0vfVd
	7ng1CGFHJWxy2ToQ+sf7spiatG1AxrJLjv7DE7ZLct8aJWn8iC8PQ5/3OsGW8Wvve0eykbx9kiA
	K67GV4IYFWHltRP0YOlOh9gxCLpyDcasJxOBRR8fPuLn1JV/gAjgLPYDRqGPDQH5ngFmN8nXK8b
	NUihMwOcR7C/XupEHkkUhwhVkV/DymVNrub9ekEGRxmmu59Q1v+2mp20xi9u6lEJczg1zEi3kAY
	rrZT5GaxjIcwPdKLAL4x3Em4sGbSv9EzMNnJxf6Z6ehtAukL1tCrdzm/AqI0OONLk/l9vXsaiWy
	378b6en6mzkxZnXWGB+Sm3Yz0QyHNXGODfw==
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr9445494eec.16.1797270020358;
        Mon, 14 Dec 2026 09:40:20 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:19 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
Date: Tue, 15 Dec 2026 02:39:01 +0900
Message-ID: <20261214174009.95841-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A0A544000F
X-Stat-Signature: wtwk5ybebkfam8hj8uaznakzpxzheyqu
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797270021-739136
X-HE-Meta: U2FsdGVkX1+vtF8fjFKopYwDi4HkH3H/viWCttple+vk8H0lgQ+ckPFcVmKpukAYIw7ll5ZMQb0dtHOnyWA9WK/q2Nmub6LN95fiJH42nR1DYtD84jfziFv2RMs0MgDkSXmdjat8wa1/WhuIldkdwvCkwtPNxZOEF+IBGXOS4P55w5Bmq6342phJqZg8NeHf9Hfl+H9Cah4CpkMgC/PpRtQZ2rmV0GK5grbZ4EEuJsDgg4/kiv8raEKVj6G7g3mRklvGwBhQR5hc+e1waFugAF9kgQrO3aI9Ajxju+8lIl+ZclDEVYHoSN8UlKJx3PYDgiO5oA2ZRfllH3U/904FkqBLY8AwHDXmKDSk8wsxWh9kC/m/msE8H7zMTidcknLu4kVGeBsKCtFFc8h6v6xYcxvIWsI5nLiaDb2ZCysa8w1eERC7N9HYKIQ7i2mHgEToIO+tK6BLgjA3/Ad+pgNM7C5oMnChz5V0pr75Ro4ayg3KLuJgAdRvxNFQO0TOtc4Na5BEbFMsrhZW9LHcqby58/xkCKiAZ1/+Br9WsizvHfvNkPd1LtSzxW39MMEa3Y7lZv4ozwqLRphyyqQRNB2uuJi+w6kKBDy295Ayf2L6/spIb3V0AZ7bd1pLn50gLzlhorbhL2ZEYHmEjW8aJvxsnM8RFyid2JZm2KAV86EfWbnr38gaMkJwWEO6xCQU3M0TeJHjdH5ilER5NYiHbYHhslEQD0wYhRTEvFQwPypIdwP9pA7BtFTjqO7fNASyfN3IXzA2IyJMG29RWb5TFgQ1hl+6fTaTkJGbnsxWug0zq71prUYdfwO4Nz5SgzOvbVsG+J1m0iF+MXoDDZFE7Hx8KxmKo5KRXyVDiJcFFRAEkNjR2MNTn/xWxl9JOL/CasSyh9OeFNbS13NIeU4SGr8D3FGfhEoo21qg9udMZ0L8G9Z4jhmbNXIVNpco7rUF4pZ93WlVcPdU1Lk+5J//kAw
 NDcHEXr8
 xv9x5CbrvuEQdKrRMu5RaKUBLUiYyLu8nESikiiFr6QHIW63Jxpn8m1oU5tXPJISTPuMUZaygYUvNJGIKAGhIfnseuKBEiflyVxuB3tY5qI0YvjMbz2JCZtGaRjnrF2m8pGwXVG2cH2UP6JUiW5Oe93BNsAcnSC8yv7sb0QVdABBY3/nnGGU1EpdsL9T7Rhgi8vZnCrQak0NkMks7e4RZCuL5TA30Kh8Skh4GCAqyw5K/9haqgE969kZS7tiLfULNwxPzRrUFmkA8EYfxdcYlnzdgu9BqgsT2r8zjNKVXruIrXat8CBCiBtynaNBlD6Fsp+qdwBsWVkR16YzSbD5azRVvx9z3+wvyv8QyrY4lXZtoc7UDmeMhta9jk0r7KN5aAprWkTAlIaKca1k4egax5x9mtckvKCX86gimOFqlOfkm/jC+0RLwFHclK29kJ8/RyhT7e5UMzckoHznlNHOkqFvgmpL2SJG9HYjER/k4TWXh78gWhJl4sJ6SPhHei000mTqRpZRXHjIv0rVR3JwduWTKn4BC+OBK8KftvRO3WGks7Irx379SG58ikO0jBsCIFncYXpDvR1UDneFZ9Gq29HriYNcHpDJ13/Fwu8+tFAHwvNXE4DWS0hubOrS1beZBmA7lD1zZ7Ggw/fG5TXvAivyhnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cma_declare_contiguous_nid() prints the requested size, but the
reserved area is rounded up to CMA_MIN_ALIGNMENT_BYTES.

For example, cma=128M on arm64 with 64K pages prints "Reserved 128 MiB"
but reserves 512 MiB.

So print the size of the reserved area instead of the requested size.

Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/cma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..a380df91417b 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
 	else
-		pr_info("Reserved %ld MiB at %pa\n",
-				(unsigned long)size / SZ_1M, &base);
+		pr_info("Reserved %lu MiB at %pa\n",
+			cma_get_size(*res_cma) / SZ_1M, &base);
 
 	return ret;
 }
-- 
2.53.0


