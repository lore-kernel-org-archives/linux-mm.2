Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5E08606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=noTmPQk+
Received: by kanga.kvack.org (Postfix)
	id 144106B00EF; Tue,  8 Dec 2026 18:43:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F4C36B05B0; Tue,  8 Dec 2026 18:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00B066B05B1; Tue,  8 Dec 2026 18:43:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BFDFD6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:43:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 38A2F4020B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:32 +0000 (UTC)
X-FDA: 85522445064.15.2BD96C7
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf30.hostedemail.com (Postfix) with ESMTP id A421F80005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=noTmPQk+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3IZYYawYKCBAqBqwy3w44w1u.s421y3AD-220Bqs0.47w@flex--avagin.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3IZYYawYKCBAqBqwy3w44w1u.s421y3AD-220Bqs0.47w@flex--avagin.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796773410;
	b=0Ichhdt0Li9bjbYiOUmBsm6QSQkbwYUwURPryQdCgUZ1aGO8ov7X8xCaz2kLLrb+qg4Jsk
	7HMtDlAiceuDlxIGqv4fuFCxw4iEBOsI9FLQGfBPcRvNFjK6wilCHaDjhpHg3zu6B8/F+N
	1iuNO2uAgUCWk9Gi1XX8ZWKFkEoMn08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796773410;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
	b=RKk9qfs75LY5QUd83R2yBIR3Zvl0c14Q8liXOnbH4WggsmKeHIaldcbyrIJm/JvWykpK+s
	4yL4zAfhymzo2teHmXzSqpiu7eX/w7vGbA3h/ZjFM9Qp0sAS+uKos11zy7/z+R51qVRFkn
	QTpoTI5ItpdcEam1S7keIinPTfwsGjI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=noTmPQk+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3IZYYawYKCBAqBqwy3w44w1u.s421y3AD-220Bqs0.47w@flex--avagin.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3IZYYawYKCBAqBqwy3w44w1u.s421y3AD-220Bqs0.47w@flex--avagin.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57f046962e9so229806b6e.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773410; x=1797378210; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
        b=noTmPQk+M31vbP2+U0njaBZVkRRqEdW6zg5JIhm9lM101EYRBN3rlxl2Dge4v1KlyC
         R90cZ8SURdwWea4wDLzkjV1Q+crBgfgtD3sX+2RwfvYpSWXI5iWUrtWGEoThpX/VAEag
         tPisulTyivlks2L86q6I+Deh+4l2m+vvWAydgqmAI60sorUIUdgPH5cjcGmCPOURFnmN
         oDnKJyKepXoENj3NomFMdUYkqA73AJQVa/Ky6xy/mQDqWiZSEb5MjoOFura7gLDhkI8J
         mMkAlypRbklIeZEYoy9HLdBawtuvFdJ/UwTegHAjSClojZdi+rCTY4E+I44knzUBxjts
         A+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773410; x=1797378210;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
        b=potAoZp7uW/q0wHx2ZrDNB0NKVVwEbN1mkpRwkzziCYw0VPSX9jGWR8+p0r3ZfFULt
         1axx+4lv0P0oKENZ3ppGCD6kEU5sATTVyPUpdCLADZ03OuyxlS008bSr3jDAh0tsT9ZW
         Q5fAdfwvGzF7lRVGkvTDNS53BdRjzF3zfNGBdp2O0MPL0yRINWRzovdRZa4io2Uo2Ut/
         lHuJbkYSQIzX2QlazNpJG4bnJEJaii3FLc3NCc+L2fdhCI+W9LoeEBC55pHayJWTijmJ
         If4qvZfGJNNJnd5RYGy2wsijnHDnHJfR/vCd9i56fjdjHiEiSEIRwm920dQBOJRq90mV
         w6KA==
X-Forwarded-Encrypted: i=1; AL+hErGi9TITLqV/DIAL3EFyNcO7fMoHC8x6pECAL3PF6eSzF+ml+5MZPCHxwYVuwt4G/D1HY5Xjvd58kg==@kvack.org
X-Gm-Message-State: APuU4Z+gcYhQfHH5SIgfNCVtIygkmhFQJLLoOFOH6b9d4YtpsBG/KHmU
	uP5DEuxGVcb7uTekXIpKOls+VJXyqs6BqdEHXCksbFQKl6xGqQ2Ot66F5eY1uxj17eWVLKkccUG
	pLi/LBw==
X-Received: from jagi15-n1.prod.google.com ([2002:a05:6639:4f:10b0:624:4b09:1a9b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a13:b0:573:3dcc:b181
 with SMTP id 5614622812f47-57f93e67a76mr729164b6e.57.1796773409378; Tue, 08
 Dec 2026 15:43:29 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:19 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-1-avagin@google.com>
Subject: [PATCH 0/3] selftests/mm: a few minor fixes in soft-dirty and mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 8ortdnd441ueihetepoio5k6q1hjqsqr
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A421F80005
X-HE-Tag: 1796773410-779605
X-HE-Meta: U2FsdGVkX18EPcbKCDgp6+KYNwsluqMeKNrFvJSsVhlwe/R48vgaQylGA++NipUFmS8TehkbqyBJZ6C2OiP2t7ly2TmFQp9RNQ2rRR3X9ViwiguoK5QLPs6sp/Wy7xscJUtxY5fGkMiiBb0ycXj+Y1cDe83rN35qZT2qzE1zHiuCJjFhwuRZhbCpFXS4jJZHnEjFFldSrPuGFavHeJx8aGQQciCwETdUFsCRSIihwsa1glaAeYIydtWm3d5VZyzUoc2gIq26FnMEJY/qqav5Lf9lqRKCp3Gfi0hJL4JcDs0EzlHd2gPdWdtekSMCI+yiDIhvXUogfsNs5Svx9M92mCJO3MVOaXWF03yuc5EOIKtKI/UQQ0bmKboj3zvJLOqZ3ECS48KZq8sKI9UhWNScddiYhXWDq+hAU+H35llxUPcj/pWBrrjcE6VvZWWtU/VQZuXt5Wmz8wweNt19siECIKzTqMwf+0cg1IKpKb6Vnix32IPsVnQ4LIbeyPLqsRXgaJ6MZQk1QhmxkW5UCWepCgLmbxbC7DuQ4na4I0QvkvPCxYqL9xNKdHBIjLcCsxHlv4f/NJhEktNJOHskn/KNNel8scE6f00VPnqbrDdRirPe2ohlk8cIFRRFXlcaDC2JMgNwACewwHczMiy2NTb1S3qCxzmBLKt69mYDVNKEwulK44KzKGu6/SxbInhlLSW2fr/UN7r/uj81oAt7QPJg22oxoEvJzg6tRP0DCkGnSvWnufkMqmRTrhuB32MkpoLLIcaddLByns4ZSmw1RsUTzEPP31BewNBJhBbLubay0b3PiHKf8AehjdLPyji0hAzGdiafft5Zr3Jg33w0/B4w/z28ovrmhld4sh6G2epjPxRFZVz4I3f+jq3hYOXeGQTYxNARYaAjZG8YHEqkG++lvgsHwRJ1tR09t/iJEJmW52t+HeGRZMYIAyr76ufFn9378N3sdg5YFWnNuFRHaI0
 i/mUiz7a
 C+kvp+NT0HHtnf0lbNHF9mBo4OZUG6JD5JZUfUu2ocDDfneg7+7tcO6TiFpLVc9Ag4peELN9duPQD3rAE6Q6Jjz5BmSNuR2lH51uZqJrz2czcAqzWICSTWoGV9MVtv0204HMhvlb1Q91SMywPUXbgThulV4LxbeeNZlo6qr7ie9DY9wiwJRqzNChTcNvUfIQHmu9y+CDVjUmmgFOkyWKVrSBe+BgoWMZxdEQwgElhgmLRsEWixulAYNLYESFyHgxOHJkdzKpqU198gk1m0eGhTT1PSJHwGkd387HiPrTk3yOWrQCChMxjiWKerqrDZ8II26DQ6Pc+TYAN7Q1BbfABGDtbIGVn0pF63O2pfc9haDUDl+/zJ5LA8SWBqdUD4RrDognFYmvmKlT9OJ91tk94NtG8WOIlEsM80Mq20yu/9YoIjWL57lRza6R+TlTxepMlL17RAL1UH7vXepTCKYIcGuTvIm9Ag9LPvaRU/yoJIveVDw26/HgqOQ1p1ULmwYVa5df3iN7Z9aryXr9Ht5QHo2AnyGbe7/eEWWbQjPjr+W1L9vfMTANuaJ1fIoLD2fTrDYdnjW+E6qgKwNfmIXrE0z9hB9+Q8y3TtT26MAge6s0jcjPXBLMBJDEzo1jdJLEFWyBDhIlqFZfXBLdxFPSD8POy84LwD3z+FdehrpIQcPKz8aBidmfW6Z7cXZL8UZRm+Ka10PqYO4/iXnheK2GaCHOvgcumf+ItxNCmW1zMgUV5uHiH48iSy/8WcWtWWtK5rd0ubA2fJBNmneypkJXJKjh2mLNMlH+ldkCJmjSU30wybj6ECoJ/6BA7JRX8mM9J4qRGk9X0WSbqVfL/WUeJM50EJYrzibIV2xTHRSKYyRT7LZtD5maVfhhPnkC+jYDGvbE3x5sxIKv9jxpVtNU2UuAkDBFEvaMsM+bNIFd5g1zHMbOzIRwAq1aTRyh0MvM7TZu45i7a8ZA4n9dMSOCxfyJGrFtY
 Wb2Y9Hxu
 /yZ1p3oth3TLdf4YesArIjNB2PhFl0ab0VovOsJQ2monwZ8duFzYSmIhkFkLP3Jh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in the mm selftests:

- softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: prevent VMA merge in softdirty_supported()
  selftests/mm: include <linux/mman.h> in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c      |  7 +++++++
 .../testing/selftests/mm/map_fixed_noreplace.c  |  1 +
 tools/testing/selftests/mm/mremap_test.c        |  1 +
 tools/testing/selftests/mm/vm_util.c            | 17 +++++++++++++----
 4 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


