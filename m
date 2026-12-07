Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACD32606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8XXNYCn
Received: by kanga.kvack.org (Postfix)
	id C90D66B05F2; Mon,  7 Dec 2026 12:04:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C18E86B05F5; Mon,  7 Dec 2026 12:04:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE0D66B05F6; Mon,  7 Dec 2026 12:04:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 86D1D6B05F2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:04:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1BD45120A56
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:04:02 +0000 (UTC)
X-FDA: 85517809524.18.2A3BA7E
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf07.hostedemail.com (Postfix) with ESMTP id 35AE24001A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:04:00 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h8XXNYCn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663040;
	b=ANXrccu7QQty6+79DGidyt1/UULbOZgaGfenSOnLfwgVcxGLM55IspqlD6RnZmfN+3afoe
	2d9q8qnXxmAySxdqjkAArnfvUd2N4EDUGNZSkLUJIJojRmj79oFOrNMeGEEj81ennYVp7W
	zmA1P1nO70dds3TWs8Tdu+V43AcbpFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663040;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iequnsdKK5OIGZ0bEqQLxuN4J2W8VScA/ylFldm1vYo=;
	b=AoCYrR2G6GfjC+lfVYNLY82qaSthTB/V22MyioloMB33qhT5vkRGxpY/OywmW7rpl1pfDK
	vIhf8IaRiV+NCozbB77Ei9WphwTOEpwxcqh1XqePmMz9qXfeC6XTQOFgkyYlbp+G5sJoTq
	3X0+/EhNenYIxldiZjVWUSOQKm5SSrQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h8XXNYCn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so4962478eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663039; x=1797267839; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iequnsdKK5OIGZ0bEqQLxuN4J2W8VScA/ylFldm1vYo=;
        b=h8XXNYCnmvsN3HaE8ze6MzjyIu6QC2HWX42osu8XanCrP1Opf3JI3GhaqdPEoKSTqb
         thZdTvd1XC7PoiQ+3l1K89ziZh5x6ktiFHIFuVyF6cHacNJgQH/YTYsgqiEbpGQSSBkO
         j+VqLA66SOZvC6AnWS1IZ67r4YvcGeXsdyfIgLHXMDPjHAmfRYmgMvs4YIXIYYGvkTaG
         Ff36e25UwBi0xCRoAdMgDokvnygWYeHZRu/rJ+gf2s5Ck2g2pRkigjSge4rkfxQWScMr
         z8S+orSVo1Z/Z/gerMPJs7PVtlxUUTipAAFUdt/P040stWqIAmN1U9K8TOpTgr7wE3fo
         TjnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663039; x=1797267839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iequnsdKK5OIGZ0bEqQLxuN4J2W8VScA/ylFldm1vYo=;
        b=YbNpGOp2QnU7ncz5Y5Pm+lvpQA666eF3vwivyqrfAKPXn4u9Q+OXm8dSlXo0CbAnUe
         fNTaAUsl5+hDoIL8vhLv5R+KVR4fEGhVIgFK+2zT4hbj+HWgABxeq/1EGyL+utv8MRtF
         CMr+LGSHV3J5aatD1jBs7ssxCdiCZp+2MMHNHy7b9YgFsrso4r10aovSg86z1VGHBIQN
         Dr4zVIZ6cBjXJwWOSZzPYsK3JrKriTMJof8KYf9mLQIunJgP5bEnr6qGKPRxcemBnfOX
         JgIFkGGxjXnMIzMuYOtxqflnH8W8/NULTmRsYda/WztVGAPXT3vwDfY9aq9guzRpyShs
         FdtQ==
X-Forwarded-Encrypted: i=1; AL+hErH5/hK7/V1yGWdFnHVjggnzadj0zXK0tX8gf+TZtgbKhcsnwkmxD2+BhsA9ZcndELvmrc40PjB6jw==@kvack.org
X-Gm-Message-State: APuU4Z9PyNHpbcq6yJMAE4nqCGBLS4jKUwFieUMtNf2F6GeCf+NTaQYq
	R3aKvuJXqRrF3bxNOqVPlxbkyaZ7RGES/4y16c5c7lPQKY+ZT2yabj00
X-Gm-Gg: AZFdTZclD7no+6N/PDNJ3L7nPkXEIAEnZmG6QGnp/V2PDx9VUf2WMaj0dshA31T5fHV
	dxZuo5bneAZnJqLaqwKK8hGt7C0kkXMIVyXXF0WNswtsiOcZJSvkDa5OX9x2nrM5WXRFzH8aL5V
	qQerItTrQB1BuWv2H93MzKxW0aiZLl9OciI8CjV2bbYwO25mTa5rqZiM7Y9EReYdlqhk6QsNZCq
	y/SlIis8ZHHirHS9ro510DMAha0n/IVx2hToRlxbBunU8Y47U7mXagFxSrDttaSas901gqCBuuD
	p9+0sDE2nnXWARCLN7DES4DZGlUNMfrVcs66wPuunSzx8gEBJAjQ+aCxyJIFlU3vne0OyQL60iB
	B5Lp3IQDxcUKUttdilB+rISzj2apSZWDMmXcd8D0Y5aKFwuVeDjw1XuDxSPE8rq2uX45i4JbROY
	Dh3mswUuYpjd3tMyMdyLmRpTZOejB+s1sGWBZAyTZHQYlYfT6nnxhlAxOj1Yd+zu0+rMEdXCG8s
	Tcajku8R4GrZtTkFILAdAYpqbJB/EkcBCWWoP2oo3gY9nX3xd97pHJwI2sqYbFOonLhyPb4ste2
	W/UjYy51C8XDzK1UgTpYp5RxiTUtx4FP8nOdSgd19vtaQ045iRmKLA==
X-Received: by 2002:a05:693c:69cd:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3875222a38emr9225334eec.41.1796663038467;
        Mon, 07 Dec 2026 09:03:58 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:03:58 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 1/4] mm/slub: remove always-true check in calculate_sizes()
Date: Tue,  8 Dec 2026 02:03:02 +0900
Message-ID: <20261207170310.2766044-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207170310.2766044-1-ekffu200098@gmail.com>
References: <20261207170310.2766044-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 35AE24001A
X-Stat-Signature: 46bx4ya4xsdfx167i7dsrd4cisdk4he8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796663040-283894
X-HE-Meta: U2FsdGVkX1+FmcLI9+TxpqS13G1ashPTv4gouUMwxj0NfMNwgVJcecNYUA7LQNnhqJU0tiJC4G4N6CRQfHBBWPduGsIy7sOSeNzS0GF1GL5JlUQ62wejJqukUiW0ossP+ZJm4w6zMU6N4lNVN1uXf9X3BEKQxPomyFHCiK5yGeAjQnPzWMFCsEBmQkoniNSjrUunvqLxH+/7zJvAy4qJV4rllgUxaSFZHRcdtl/4sxsGs0Pp8Za1mu3/0jsbnP95nV1VNPxzSCytmwUexyGi3PEcQachQNvmK2JJ+/WkFjVCIz7l8r/nrmiZRwgV62r9co5PMnyEE7c71jH9gGGieV6FGb6swfZFHX15EsTFV+cczLMZGZ6Qv940Mn6mIgi46gG2wIFCx0ZIDsb8LhT4dfFweJMRGws1vVR+xNvKGNI4RNaO4tmEHC8eutvBiRO2AeXmrBwHcs1iCInatDxE2cBERC9wWQelJMzTI5XwT4HbQV0YayqkhvlFmqjIfSzpdwEDkBug85AeXjmaGuhaRu0vk8rHtGfl+JzO0wNVL8PZk3bHiiBX+nMnzK7w9Qqihvkl2lW8rVl8/m0dvSm0wxsbGqQHbvvETCEx3DBrfUylAqL4oSC7ceIulUDN7WHqf3Z76UNbQR14AggVEHQ8H5KciKCP9oYQqPrEkljzkeRtX0lVH8OK9vThSuTmcLar821w7oP9mp7aMN9SY8vO9V6Ty2dLCGieXVdE+DxHgjzk7L/vGlpkWpp9cpJkWeJWYENL5fawuA4ELaLscqKR1FZVneiQBv1Xzv1TDGm7dJXoClYxFcD6WxsLz4x8D8ClZ0bDCymGc7WquNBoTA5iPVtuX0MiaJ8NEg4m3Pu3gfpvDgNkAKIPW2qUcnEAncTPEaT73cywiUqRrM0qDGowfEJvQIx5t+vTcd8OHknGtThw0eBBePM4qmQw0vOLd9OYDSQbaCqTCbtokkgGMNd
 60b4JQtk
 tJYpcBjvVOPG+GUz6LxAGDHWxwAf1nXtdqbiuEOKSuLJi2gqBngv3EdnSytry6BawF04wMqQzi5JLktg7BTqui9KQLm9IV/yx9a5FZ/3IckLV33IBGahUJgXHqXXatP2ogGuJZF4UH3921pOAUfQ+wRpjoZeiD7erZmkpN3WBx1Zfen53mUlVLWx219MGV4eP9SzgR9t28a22pOrld7hV0LaRA0TPNEJvRMCcBN3O8ObPCezvn6oF87btG7uBz6N7rzyDRqhwLk/vz2JLpAMJnqCVZXfvhiAtTsJBbH6QOEKmh+Jfmg7SxsEKtpQkQYkm7LF7c/Fp7mFlkUBazK5mj7WOYZ/ovb1bXfZBJrQ5Kr/K6XTtaSPd3SGS26lQm2++W0OEfxUzM1msWz9vTyOt0ldv+qB8pFXL2zPbIApCz26j7ERkJVjv/VzbISHvXDMpNZDygje7OFVGg3qPbhnTEACIdkoVggIH8yfFpX3iwbdV4ttbSyH5R1mPzJ2Jt7C8WaFfSN10uIN7mK2w43ugu7nPjXV0QAS+zKGWuuqnugZwCP4mbXpVlZZxnY5ljoBNO+JpgEBG+5DV70AEkjpDhraRSiLsvimfg77ztD9L4spK8bBnZiZvgHTGV5RfhTUKu8/VioJ8CsYwALobO/a/BWIC2JOEeL6Eo/YNJPollnVeYSk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When calculate_order() succeeds, a slab of the returned order holds at
least one and at most MAX_OBJS_PER_PAGE objects, so oo_objects(s->oo)
is never zero.

So remove the check and return 1 explicitly.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 47a664427c50..e966a0de1515 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8233,7 +8233,7 @@ static int calculate_sizes(struct kmem_cache_args *args, struct kmem_cache *s)
 	s->oo = oo_make(order, size);
 	s->min = oo_make(get_order(size), size);
 
-	return !!oo_objects(s->oo);
+	return 1;
 }
 
 static void list_slab_objects(struct kmem_cache *s, struct slab *slab)
-- 
2.53.0


