Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 146B1606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gs2vZG6Q
Received: by kanga.kvack.org (Postfix)
	id A92C56B05B2; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A430D6B05B3; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97FDC6B05B4; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F8DA6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:43:36 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F0DDD4024D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:33 +0000 (UTC)
X-FDA: 85522445106.28.E47C9C2
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf08.hostedemail.com (Postfix) with ESMTP id 32E65160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:32 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gs2vZG6Q;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796773412;
	b=f4IGdfZyK2T+ecNOR1Ee07MN1tORRjqNgKCazedEFeqMkFmC/VoQcVb+RDTkHIiX4NhKAz
	feIcyDgdzM1/0RePkPwHL70ndDOzKjqedpmVLgFJWvChsBQ3pzS+ZOlmPPtvq2LoQQDtp/
	Mzsydf4qbQwSqNlkq6kEQsS9GvO/WAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796773412;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
	b=xWlVz0xY0dKWtGJkdIbIQ2GqrBnLnZAQpQLIFaTHck/sn49xG5fnJzDSET1t5Qi+2OkZ6Y
	GXi2scDcDDcsntCeWZcOH2izBFfx1yLOzKysvtb6xdK5Gi6/gT07ZYE3j5NJR4/x7uB2j/
	oRozVq7wIUpGNNMQa9mB2jArHQvFzAU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gs2vZG6Q;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3I5YYawYKCBIsDsy05y66y3w.u64305CF-442Dsu2.69y@flex--avagin.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so203997b6e.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773411; x=1797378211; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
        b=gs2vZG6QWdT+8JSUC0CnLbcw5KHKItlfvNA6JHy0wuQhBjZNsKC++rKygHdOtuAea4
         dUe7lHS2OcHKsh0n2O29TNSy0gneTJfyVOLFQu3Cw9b67em3Ytlxy6dTvGC/UbND9WY/
         uqEvk4bUJ+0IegiFadirvclSE8NYekI7aXf3sH+/T73uN7TXwVyKpOoon/icp4g2JIuk
         VyGLfaG2JLulf3sojzemEtgn0XURfCivFHQ84Xry2uXdWpSfEji0E+SC3eQ5QyQ3V1cA
         WPPDhMwFRqNvbz1VfV8xtKTBvnKEjTC9f2nqvIjbizO7+QJ1D8Jntr44TJ8MnYpT5ZMd
         qGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773411; x=1797378211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKbK/NvD9RhoOlsml+yg03asG9OjZtaomjeQHdtgjtA=;
        b=U7r0Dt3zyDXRCju4xIg6sEYDED+o8BN70fO8hTjoFj6f4QzA7IR0Sj8FhDI6WiOfr6
         yWnFV9aHuJIMwMP/3fW3CiyNFL/9zfZc9K3+O6gvUx9LS5o9CwT+L75c5fzcIvPOToD8
         O3vMh1wHZSUJKmtqavmTOPGNC8ZIUJm42Pvdz7dN93zz0kPfmJJNMq6bBzFZv8R8Np1J
         2WeLvBIjhNfgmqtj8QYBfrpFhUwJlXrBakclMJoghtOQGLHdxTT1nbzEozl41a44xzrW
         utxhEaa428EdvwNrJn0I915KK0KWpCSgOOK1CgKRhlk6Cvut1mXoUG5qWgeKe7Z3pAG0
         NIMQ==
X-Forwarded-Encrypted: i=1; AL+hErGM2yl0xqhJtsySNiLOAvk8L39L7pY/cURzUJwtUyY0zIehd9Qp876jTrH+Z9x1wEaKukQ/J+umaA==@kvack.org
X-Gm-Message-State: APuU4Z/znQkkY1Tk7dISlR1h6NM/qXVFgIIvpFFdrXdelyu0eDRU020l
	DjzEATqrJvtBU3u/nxktudQDwXTATfRYNmjdSBNdRGaaDkuTELvc3Etp3sVjyFHyXyiVkp155bU
	2AMkK8A==
X-Received: from japr1.prod.google.com ([2002:a05:6638:441:b0:622:be23:dbe4])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1388:b0:4f9:6348:cd3b
 with SMTP id 5614622812f47-57f93dcd8afmr893149b6e.41.1796773411223; Tue, 08
 Dec 2026 15:43:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:21 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-3-avagin@google.com>
Subject: [PATCH 2/3] selftests/mm: include linux/mman.h in map_fixed_noreplace
 and mremap_test
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 32E65160006
X-Stat-Signature: dwsku57rcodkyz55gudjqm9sbjzneeqz
X-Rspam-User:
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796773412-232895
X-HE-Meta: U2FsdGVkX1/+kTz0JLNTCQoB/9wd7tVZBl161bazx/yVWBZZRFoSGt1dUPn7qrpDVNAwjLTkTuMnz10GR12SBpseK5U6iXXUypt5ilfdZXv+0hn+xtaVEa2jsdz529QPsJ/clTrh6zAHoE+cvOasvqzvVuPWerc8Mne26WlhTBS46GsiYlPl+PQbq3cziqy4yoOPCvJT9LwODRGQCOatMu+0BJ4YE9svClCpldkIH4jb4Y9C7NifLvMdQ3q/UbGPWPAPSV69J5CggwyXL26mEW++z1wYNPINjVFgTPUbcRdGvcROBEETnvQ/pKBBkfUv7Oj96sifzQ5Wj3PBuoBBwdzzUlcYT6aNTS8n44SALovTFk2nP7P6FNyvpx8LQEUjl0VjmdSOCT5ArtNM6UMKHmf+437bTCH38UvCAggToLs6sqJGFN1gUbwJdb+h4YVxDShxiekblYRket8rBXBAsKi/dOakv+zKYxvYHryQGQ7kwyOKN/jGMS13RQr1XRtYqZHOefgAiYodqbkwXna/zY58ONMfkbRN8+uA+zfoWBZlRnbLk+A1917uPJvKHUiC5pznJzjT3rg3OLAg+xZOTXsOASwbtks8UZ2PcaClFc0QYJCUoc7kAfzIjPv86qWgCs3WrjnVUOyT7G2aKvGFGNqWM0Tq89/4iKzeXRjBnaiZkqwB05oBx3Vc2rhEb9mRCooMjgY1Ze8sy8jzRtQPdG1ubEwck27d7vrornJBUdWbvSjtvAXSG2rs0keKyF+yTS+6GbHHGceA+U4/9fbwqbUkJjRBNEvwuenMDqtLeTujtjfc9VF3y29EnI6ck74MfjZ2mcioM+7W5yGMXk/OSdKcHMXhLdXJZNMWCHvEebaqa0Z6N81wAL8ePWS3XyEaEgvgP7dK+LfMIh3Ieyhswe635CSQAbYwDzryPUteXh9n8Pv3d7lly7/NEN0eFD0/BNUAz0C/s383ISaGZvS
 02DLVGlf
 6M0sxB9mLBdjgmKo/uyfEti7B+/BntArfYCAXfEdcM2ZqHnZWtrpoDijlqxFqV45SimPM21JyFOQ37m6d0L18sOa7YOlPdSDMSWQIJ/lLtgfKqe3U/2fH8BzdP4G7DeekGW5+vhb7O+2cGTA6+E/eVOTg8bLcA4U2YA1XUrlXk4GMdpogrDx8I43EWleY4skEIzpXBOg/WM0vesAozxVvRnkH3HCPjjnnRL8pcS+fpCJz70tq+deRoNe40E4Ia/h/5KM3H9brvotzvcFCwKclvJd796VaRoEEELsuAIwD/oCMVa4bv9On57U5KEgNwv/TPzhhqy0J61TO9T8qQigsXKutFaRsUGC8W1jrfQTXwuxW0UsIVTSFiH0MCKx7R67BAKDCuZfRWNQJqIWLTl6lzsD2ggj16EvN93KaTcth2qht+z7hnUGr/md+1yeKtnNGqAH0ATRsGRBiNJuCyHT2v/OPHJNFoYBuxh+APhzVGqH2qeYuMdbQ099cJtMgKiHIy7KjmYmEguBziSN5GbGFCsUFaUU1oFD7AYNH4qk5ZS67n7L1doiRW5Msrame4GOaevnp7XHAntdgTcoXgcbUkaJcPBOJs6ohq1uxvjvjfOwJ/Lqg//IxjgITK4Ajc7rtmcoElrH6xavwAwV8xGJ7wp55zeYi6Lbr1MJuFDhFqKHlhXH9qezgmmAeuuPttAAqsyBwsTE+LHdkxmBFBiSlVH/q3OWwZAihZmF5E7AjF1XdMx9G0X0DbpmIp1b9aIKJJ+mCy0WNwgo7M+0Q3FqQZgAo5uMHAO+pFvITkbJKDOhgOS3ZQNzRJml3L2/KeuoRpC0jydZHCWRIH3t8SkaXJq2qySvr++lJOnSe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
versions 2.28 and 2.32, respectively. The tests fail to build with older
glibc.

Include <linux/mman.h>, as other mm selftests already do.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 1 +
 tools/testing/selftests/mm/mremap_test.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde7fe..899ae8202e26 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -8,6 +8,7 @@
  */
 
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <errno.h>
 #include <stdio.h>
 #include <stdlib.h>
diff --git a/tools/testing/selftests/mm/mremap_test.c b/tools/testing/selftests/mm/mremap_test.c
index 31b484517bda..aeb6170d8e36 100644
--- a/tools/testing/selftests/mm/mremap_test.c
+++ b/tools/testing/selftests/mm/mremap_test.c
@@ -12,6 +12,7 @@
 #include <string.h>
 #include <sys/ioctl.h>
 #include <sys/mman.h>
+#include <linux/mman.h>
 #include <syscall.h>
 #include <time.h>
 #include <stdbool.h>
-- 
2.56.1.987.g2ec0ab4260-goog


