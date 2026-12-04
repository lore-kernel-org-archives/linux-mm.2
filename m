Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36C19606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJEooPTS
Received: by kanga.kvack.org (Postfix)
	id 2C1296B05B5; Fri,  4 Dec 2026 12:32:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 297CE6B05B6; Fri,  4 Dec 2026 12:32:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AD8A6B05B7; Fri,  4 Dec 2026 12:32:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D3E3B6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:32:33 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 255B41204BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:33 +0000 (UTC)
X-FDA: 85506994986.18.8F34FBB
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	by imf21.hostedemail.com (Postfix) with ESMTP id 36B461C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:32:31 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sJEooPTS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.215.177 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405551;
	b=3OzP5wkvIk+69wU2jAFJxgdVPxb+yisQRjEm0Bl/bJwKtOqG0KTsl5PvQDpSGQAGzQPy+e
	eIxOT38N5J8TkbCA25+/1GmwU2KB+d/ka8nKr1PLHVvMzJW3zHWz05TlG+DqgzilUu7sAP
	RCuBoLS4KWCrmUUqKkH+kgrVB8xdtjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
	b=qgu4UvpCCvnhNZmVLd7XC2F1PEMBFasFrJ0LVfRBci8Cw7+8h9jhOWsrIJEFhiiA3s2CP3
	cazEVytRa1mX0qDJOf6KsVWPwvk9x9wyYy+zC1gs+nIcbb0YRseZKe4zOqcu66ZosykFT1
	Er6MkHmWVEGdheWIjTeDeim6GmU7ct8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sJEooPTS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.215.177 as permitted sender) smtp.mailfrom=lylin1023@gmail.com
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so141331a12.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405550; x=1797010350; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
        b=sJEooPTSciCcvyJaNfWvRuYLSEG/5AUXvk5AUPZ4vkKda/jyYeMLG50bw/oqDPBKi4
         Ym+OAT5SDKMKXoclfYEqx+j79y4VM1uEAKWulBdvcttSVoZIOrDRdYF+O0MZXo+QKgRR
         HLp26kiRd2Uz+nkV79OPWaAXBimrmTOugpD7T+kvMGb0+sceF2eKiNhGkOKHTGDF24JE
         QUdXPMNr4pKwGRWAWm9l4OeWhYetRVlOmIhHybj6/2jgrpdz8WDKLjMFy4VuOuUY6Kcp
         Tb6ielCuzqoRqy5zP6/uOPvXjfLttYZ9lDQ/PaRevv/5xGbay56w9G3J0lbXigDWEOa7
         pXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405550; x=1797010350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
        b=vhkm1lqSDiPOyhwvMjgrpZJKrRq81bt4xN600HOII7If8tObmDYwugVndIdBHTndOM
         IoL87XVkjC1xRJDtfTs9vRBcFO6gktex6M1ry3Ednb7xsyJkiaOp0OCB1MxvoPZMU67n
         v6d3V1DIQ5RQ9t3C+4A8fONr/mFTb3d0zwKMFtfltUTf5ovxoK9nWhqTu8CRZ0kmp0H2
         ULy2+Zl1kftY+oht1W+eMIV3RxJfV1xnsA29ay5/caTGIyI3XdwmHQ28g82L0WvXbXPW
         nXi/5Ct9gBp3X68fbWhiU9gUQNNK4/ICN8+NCeACwkJjR9YCjYt7XO/NsrW6OnrbQIpx
         LVtw==
X-Forwarded-Encrypted: i=1; AL+hErF69LpAyKOVxVKoJTgbzZ9fq2F3tFpCGLkwIonDnd9SLEpNAz2mjmV5CCBYBWVcDen32YpZT/AzqA==@kvack.org
X-Gm-Message-State: AB4q+uEACYCGZydYKE/NiEL6sTKSoZIL1rfIf177K+TjMJ+oZIiBXQI/
	kKDllm99c46R+lOqSPAsGOYoITiQOyjs4WzUftWW94Bru6+NZyax78qo
X-Gm-Gg: AZFdTZebVdAqLe16pCo3npVVnFMYN8X8Ec9PEMASmi6/yX/ewal0tvBnhh3DJkCVkNe
	+sEcRwIFAB9UPq5ir3XBjcgDXXrbbGBORBvDHlV3EAiiGzqwt0EDGCYj80ihM936+10Rn4iDPc6
	2+jndf8Jx6wsP80trrsGf70d3uLBbywyfifK7pBJ1/7Yr71A4NyyGOMcvauRq2DmqySJtuSRFS1
	jATiustpautcCAPvy2LgVYByRPkoJG5uspOfPEwKLQUCibdj5pawrloV0d9UfRlt3pqivaKsPiS
	HWRNbI4SydeA1mucw7L0WG/pHlu8T/i0IfpAOt7rMsH3X/pnfjIqf9GtU+yhpp0K+Q6D8T4oyg5
	MMZCa7IPIZ5O6ejTu1mTilrESAHOy0UcgjqGTMu1bv4cEAFnysNLkZe4PU74r0DHXAWievlN588
	nLagRccgk6oDF3QX4VSi12CWI7FcRyyjYUNdVEpifQn0Ry2+wPfzkMe42NXy6A4oiNNR2CdMOOK
	XgSQsZ9aSIV2pdWNowyPGWi3ZJ7TZ1JoaCULN7QvjP+vg4wkfm+527z43XRo0AWZUdr2eRFHAPr
	QfR88Gqg/eIAFQgLpYrbakFEScZLzwYPw8OPMUAj20CRbrskUECcI5j6XxQ=
X-Received: by 2002:a17:90b:4b87:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b5e0648cd3mr1626667a91.25.1796405549929;
        Fri, 04 Dec 2026 09:32:29 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:29 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:57 +0800
Subject: [PATCH 1/4] selftests/mm: don't wait for a hugetlb reservation
 that is expected to fail
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eu5pe49xibzq8fiujtna7zwdu3nn5f1w
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 36B461C000C
X-HE-Tag: 1796405551-882363
X-HE-Meta: U2FsdGVkX19A/2msSVtYBJ2z8+9jLboeorE8lOzVaYmqbZGmy+Dp7FionbGS+SXpsM9ZyWUOQbjefWgQ6M1jXJxNW6o5QgNboSUlRlx+6yUrc4P53Kld8kdp+9omo6nOnZ7RgdpVkcpygK0+IImxVNUaz7JqLt3OU7bn0hD04rPB8M+vI+35bF0MUYFWZoQG/ybt10+rzsfBlB16vboZ7/Xq+v+NlEilZ6LSmnI3EQLQ73KUwKCVdXmjmaPRvcLwwLSJY1pUC4DOlRT0hwvo7i+YTKYVAKsfd95TCbZO/1bmjk1Vj8zbzaqqMmbKG5ZBeF3Kq0wLMR7U1eCtPhLQRdUAK6TJ7Efvvq7a7XDrp89Kov4BG49meIUUr7HrxcJNmORO/ooTtTqTUGOrD+i1RdVV39kGlyuM3GtMSAEvIWMccMzJkbX7vjKO4Q6ZmsKKQGVsnWB1yHMGQxhbJ5LdMm4xsVw0+Lc2FD9DIVbpkoOz+uxMUMOZcMKshR8OofytYJFaK+/iCVUSLaNeGmRmiba2avYSU1dWqGauFILBP3udpabaFl/6Y6NDjUWV4sTi7mXaSGklh7xtCYuuc1ag28QXg3eMkh1lfsilciQucincW+2Gt9yoGH8PaQYM5CzXr3s3uqn2Tmz4b43Vx4scJ5iVBJ8HwhtbFsbCRcPbxrpGxLzph0Fi67aOblIm+Ln7W6BjZqeDiGbiA7hf85Df1yahFFI3uYUYumUFaonVQS/dADcVdyenzwhmZ1Iu6iTy1BCp6kjxO4c3C8ZALb0mwZ46iUD1lt0YzLeaHtexOHkcO9Tw0n2YpVIU3svtzbKSPlCrvt4j8P8CCnJGnr1YiviULnBwro5R83UlQQxNHOmRf6oEl8euY+idz7JaHgL5KuATqP/ApJWjbw4zpDCnhZrtyZW+Hj7aYZfP0KD3ihqTo06H8P3LUX0S1LRAr1uAhYwVl7Ty4zkZEVbQ4RU
 UXykhKSC
 ghWeERdDkhi4Sk6CUKByLZiu5LJqFO8xtR1T8tSgA4wS5X0rJhqXE7Exh/kYwJ9AFLBdZH0Hzw/2MVKZjQfotepZs1/dBZrIcmImJaBeNjSCXvYR07j9VD1RW+ZCZMlTTzexaGL+sgrdBrAZdR95k8QzjOOTqLD1v36MMQvEeCaUZ2UM/yWfXbjT9g1kNR6FTMnEPGCDFasrQzAHaYIfP6RDbdvlOzPM/nL9Gm1vqtAr6E6bKfyZBHirlwhnDqs1Z3TeWL9qvDrLr7C4TCNssQbTYiq8oElie56I9B6aw3pbFUDhYUSq4GmJOfsRNlXJXQoBJOE0S8dL597W9Fq/qeJ++Wxs/2ohye5nvIXy30DQDci1IjhnINWgsESWShZ6pPdYnS7jIS1sczqn2NqOuVxAS1+JAxLPTWI7B2/OamNinx/If2AAdjpkTLgaKXPFRw+glCfucoUeR7isiDvQfqKA6y9a/Wx+2o9CqlyuTdSyS02PujBOJGnrsD6GxhFBVDGuajlD6AkUPO5p6xfPTW66BYV7UhD1AK5gnQU6YKnHkpPQbTL8MHbNgciUMCUsJBEcCdmXy7SRtJeLOArW89qKjJJFz0pSzjC8Kdg+zElEW6AGfGyARNZSwBQqni1atbjnZ41eNqMvIaChjDNjRqRmFYkI1xqmwSUjWs3RwawjT2oo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a synchronous write, write_hugetlbfs_and_get_usage() waits for
the reservation usage to reach the requested size, even when the
reservation is expected to fail. That wait then times out after 60
seconds.

The "more than reservation" and "more than cgroup limit" cases, hidden
by a stray 'continue' today, take this path. When they were restored,
the hugetlb category of the linux-mm CI hit its 300 second timeout
after three such waits.

Only wait when the reservation is expected to succeed.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b2..043cc1b1eb5f 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -252,7 +252,7 @@ function write_hugetlbfs_and_get_usage() {
       "$cgroup" "$path" "$method" "$private" "$reserve"
     local write_result=$?
 
-    if [[ "$reserve" != "-n" ]]; then
+    if [[ "$reserve" != "-n" ]] && [[ "$expect_failure" != 1 ]]; then
       wait_for_hugetlb_memory_to_get_reserved "$cgroup" "$size"
     fi
   fi

-- 
2.56.1


