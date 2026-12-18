Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02648606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dcrWLXkz
Received: by kanga.kvack.org (Postfix)
	id 6A0FE6B05F8; Fri, 18 Dec 2026 07:01:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 677F16B05FA; Fri, 18 Dec 2026 07:01:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56D496B05FB; Fri, 18 Dec 2026 07:01:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2DA0E6B05F8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:01:20 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9738D1206E6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:01:19 +0000 (UTC)
X-FDA: 85556963478.30.E471B37
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf30.hostedemail.com (Postfix) with ESMTP id B6D5380014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:01:17 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=dcrWLXkz;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.54 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595277;
	b=Px0IVcKOZN/l3QeWwFByKPlLn79oDdLrpruyJ03zPXPSTv4r3qhbq0lWPQaBLJJX0TCV1P
	k6gGXzvQT/yKE7IfcxdC+KJiR3BHe8SCS+3FOPj3aLny3Y2P4dOGDJn6kOh40u9WeReJxq
	poLUrP8tEpIfITIwORjGV1q4XByNEZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595277;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
	b=Tv3AGW/mepMiS+n1IqdcNfszzAZWbYR12Zaaeg4kJ0vD2os0w89/2B6gJqULjuUOdaDvC5
	yGFajcNN0qBjAMePF7xH4Z2Wn4UF4jXo8NekhBi6vnm75LHZk1ZXs0vJ4n/7lEI/3MRY47
	QWavanc+cVsxGGjF5EWDt2AFP3T1Dp4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=dcrWLXkz;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.54 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1618840c88.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595276; x=1798200076; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=dcrWLXkzSVMK1y0fVQfdpnjSKMYAJZaoTmkHR4Yv8/IR10zFf8EC/tk38DKKPYqI+v
         mdIo4EzMsSIWvZY/7QTIGku6ODy2TNw8vYjSq0g/4i4PtdFB2qJPO+YodBQq8xYJXYEr
         WCIu+LmE9lL4akNjY+ssfB/aYptyQDGuGlozbauX2aXIaps6uStJ5WdZJuSSIQCWaEBE
         VMJolmKIg/hyp5v7/rn6iQEA733YQf8s47gaX6iJd/KXwJJo4j4xFvo25IrR7jh9YxOb
         sVnjsMsA34FHFtzny9VogO8+2YI2gJCWfIBNP5R+uVkvntclr1B/Cs5+eIrYu7E+2/9b
         P+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595276; x=1798200076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=pr4XNkR5u5efPvJvImyW9ELQBODAUUXBvZxqmORtzV5nNX/UPAvwbrC2tV1pftytsu
         2xM2grZM6fUVkmxDMu9Uyf5NddrYYNNHF/QMi2/j4x6Z0mbSW3rvLWUWo9nAGvQMqgOt
         GpF7Ub7VKk42P4Z668wWibP4nkv7bA7GdTbiHGendeaDue1bOJqLZ/sw7BqdYcO8DiE0
         c+jRVb9WgPKCkrDc0WaEdi+qjGoOLjnF+yC9T05raVbFWzoXFSikg6kiSJLkycNa0jxe
         uLXQOs4LONH+Aqhh+8cHc7UrjGza4hBQDzjBaWfpWDK2wisFXknlrExvhF4rhiuTa5Xs
         eC+A==
X-Forwarded-Encrypted: i=1; AL+hErFZmm24p45bJq5aszB3DcVbpwZKdX1m/AGq6URB4jAy3U5/z18ym2V/lm7wXQqtt8gqoQQ4g1w9Ig==@kvack.org
X-Gm-Message-State: AB4q+uGuHWpKoDxB9f5pg7I+M1xjYDcWcWgbZhm32UA5aKGdK1QFfFRp
	rI5BBtA3r+3JpDLOKIFP+uAE3OHxX/IcwpqS4kZMfHsU9m9n2EYowcm+yV/SnDQLlpXD
X-Gm-Gg: AZFdTZfnEMN6/tnBJimutIQkzZXOIDji5EQucFg7IknotlNW6HxGQuKjb7m/sHuOZv/
	LaLiBv09CPuKIjOag3SlJNUTpFblWohvTwmf42xQxPHRzDofHrm5DRzLKfhTBQaCueJaZ1Rt2nb
	u8pqLsWvCpVG4YxIS/yLkDKa0GPpLeCkra1m5XDfjMopEodYSLct/43DfAypF1O1AOSVYaewDqJ
	BZz640KuVZKq088cOlOVXJOlzs+ahYRLfpbY+qGzhCHZy/8BdhxNLwXoO3iGLe0IqB6xD0rpj3X
	2wCRDBchLxxIkQnStB7oTEViRotK3pdCrbnV3eNu8adfgtb2GR9sk82RTl6OAy25aAuTjZAjyZR
	gJRslCkWv/OY3TKrfPw4QxkXxAMcNxAeKeN0TW5DQwBPFGA4YTleaGLLrXn5c3yGOVUkOnVlOYb
	uhUOkIRrAalbfSgNZsfXtYduEmlL4Uq2W/Pbm4j43Y1fvk59nkXX893VJJzur8bULDq8DY4S+lO
	4+0p56K4U0S9i1mcuvYa4cVrwxGf+EWZWCkfpuA1UCfR2cu6C+p2MKkI2JN0ZRtjEttrjQZdPEQ
	LKt+8bqLUuNQq5GNcd0bWWbrDOCvs7tbm1zUYY/0VhXPgvwPDFbN+nmoJxuFeB4YJtZQSsbJrHK
	WzVceWBl1bn4DGCI6q5UdXbKRGz+tcZJgV0izuvCbRtkHu4T3UpaE7JeW/P701GhKjWyzm4T2Ru
	TYNAP8Hq89SuymBGV9Et2MV0Ev+xwgddjExK2r/+7rJllBUtrTeuQ63YEyltXw1jcjWhe3D7ZCj
	7aEzg==
X-Received: by 2002:a05:693c:2d8f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a725a1433mr6997306eec.9.1797595276177;
        Fri, 18 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.01.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:15 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 6/6] MAINTAINERS: add an entry for the Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:47 +0530
Message-ID: <20261218115947.11385-7-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: at6u7zmjjx7sxifxoxrmoha99p4n3ogd
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B6D5380014
X-HE-Tag: 1797595277-68317
X-HE-Meta: U2FsdGVkX1+C0BIuTVRM0OqIjapeo0Cifw6Hgwhg8+17KAAiQBOlef+Nb1xVu1YFv6M9kDz0dPtauU5GIpIcKNhD/CktxT+ubyJ+tay9yLQdXQnFSyaryx+gxU8p8KQIwhVIH5zvuWfblKcLTEkWTNQ7kU+B19eraT9bP+nQNI7q5oWbkPoFfIjxtILZ4ndZN/fNy96qufuQBOQ/RtsJy+fPFe7iQClDKqyXAmOqCB9Qs7BA/li7a07oq9usHYuUQKQ9oNUtSX9naI9yI2GzW6wSiMqpbo0VWlRicQApc5KKdsRoUfwlxJ6UN9jLFcURyVeIE27IqVCZvvq/7i1wgiYTc/6MbZzNd5BQdCuZZm35mgl7jpdxG60GKaI8X0m3NMRaNpPoOBqlxBdWeVQ6RBMVVjnK/Kc6ZZXYPqGQ3duD86gB2I1WkGFbPxMDb44l4yfZU088bQ6kHqICy1j5bXKIeqS5rgGU932UYG8HuWWZmB6AgiGKWxElfqrHmex4f9H4hKaan+mAXJ9bmLi0Xj6VaEAeM1ZZl6Kmz75XdIi5a5yFPmQUhLW7axudBsr1L0h0qBpRcawvK1HeZC7IcpHQfQNHIk7KfUrkEDN7bE2n8iegSXU8xL/XC82SijkZaSpmtUzUSckZmTAiFwIBZJJPuIKzZIgoaYYpQfUIAmntHpd4+hY0ux1qXS4k37y28k1hEdnVdk3MN7tJEplPXFU7fXcLU40nxIdgcNRrr+mJPFoXnLtCnAsI1kjEDl9W+ng12r2jJ2GdFIP5U99Q8NUeObkLK+OdTqsnhl0NpoBSCp88vtGbUn0tFB0n8HAf20a4Fo7/enJxwd/o0KCMptV+b61loZgNDbbnjmMeAkbKbzyjaC/Xlj59PiJTEPrrJN7Rf2efarwQXSgVi4jlL9Rw5c35V5xyU7O/5vQc5LCZKChzdzawFf9pZ50o0NyibDFAwADnCafQCfpVZM2
 fan7hVX8
 KMEXcOWvRIeukEWbD2SlypOxlx8gMoGi8Y9GYZ5KZiS7M7IbeeS3pEBnF6xMYXgRQAdAeXJbwJrZDS2buElK+x40sLRGAJer+x152rVqJl5/4cHcm1AjZyNyrTNHcbUBv12zLHaLa4WGkytSxLMSvnjZZej4/3AqRkf+jOBvHPND79dnn1s/VsPC3YKYPicRUN70XVtq3v/Sushd2PgCVUN5T9x+waU6+IAc37BtVvSQyRNG+PLLC8p/H+SGdUmUNc+rWbhOy2oi9o8Be1F3m4/VSLNcd8nSIt5L77E/Oh7UZtWBq+1C/7uw+xkvxwnHtvihhW/kvgbt7rplIeyPlzBT+J+L+RVpejJV70SAe4DRxAjPpQ5ipgSkw3QfrpjuebT8k0TUqT9mEq45IabVmjrEgQGObBq0ApcjzwMt55tOkqZ7R3vNqID4XVlOAbjkHOsWmwMvIu5jT+p06WXVWJxlE8dHobCbYOkN1SUPBlTshS9FisjeFGsETANx4OzB1jZZnHnCWqZzxIOymxRuAGPbBV6NKGFR6pcKd8ppTldhSbTChLaR3n11uitWYMTucVNO2B17E84gEDFnBu9V8tub6Wl/o37AYBcxoneqdOjHuXPh1se+XSLTA1IdhJvEKlr9xL4/v8dvC7A3Hs5mcORsMQNZlvjSqQIuBoo77m53c8wUWK9RuMTG6xpjQPloYgrGgCKjI04HpcGrRyPO05qmsHEU6oUq0mINeHokfjzvlr7oLSsUhvSjuWARjLbxSd76A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the KAP maintainers and the files they look after.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f53047aa8..0946d151e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14118,6 +14118,16 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/radio/radio-keene*
 
+KERNEL ASSURANCE PLANE (KAP)
+M:	Ketan Bhardwaj <ketan@armoriq.io>
+M:	HARIHARA SUDHAN. R <harisudhan@armoriq.io>
+L:	linux-security-module@vger.kernel.org
+S:	Supported
+F:	Documentation/ABI/testing/securityfs-kap
+F:	Documentation/security/kap.rst
+F:	include/linux/kap.h
+F:	security/kap/
+
 KERNEL AUTOMOUNTER
 M:	Ian Kent <raven@themaw.net>
 L:	autofs@vger.kernel.org
-- 
2.43.0


