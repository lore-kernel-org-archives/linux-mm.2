Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 866C8606A685
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WzRPJDCt
Received: by kanga.kvack.org (Postfix)
	id 088396B05B1; Thu,  3 Dec 2026 21:18:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 038966B05B5; Thu,  3 Dec 2026 21:18:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8FE76B05B6; Thu,  3 Dec 2026 21:18:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B85426B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:18:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3B676A78A9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:12 +0000 (UTC)
X-FDA: 85504690824.04.0886E62
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	by imf24.hostedemail.com (Postfix) with ESMTP id 5C985180004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=WzRPJDCt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796350690;
	b=UfBu4YFVX9yg5WqPy+Pz/k1BjGAMRSFJqQRtfeeSJpAVX+QZquijoaTB0qEd2q+Bkx/dUV
	+pNVXzzF7BuDSjWJQtkHZAzKvuBsJY6rgI2ti15eE+gjfJMB9lbmWIBqi9e0tKD60RFnSh
	tBhbX9+Vn/13Ylxd9EUecOwg0+e0TWk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796350690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
	b=3QSbR8HAZIuqZi+tctnFGUhl4aV0G/2LatuTng+7zxOGdvCDXU+qLOvjHIgqdJj6VDW6ka
	vLoNTZCWCa/Z5oqBKLC87vmk4nhYtYCJdC+tCmipJa91WQsI7vvlEmcpZFHX50bATMST9H
	4MTSy6oP2zp+9rOmVGgZ4RH2kljRP0E=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=WzRPJDCt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4e18369c8so3003917b3.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 18:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350689; x=1796955489; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
        b=WzRPJDCtfFPE12Qjg0DoUXmuWljwSK+OdkpRE+Obo0SepepeIw4sT8AMaVRgzUpZtq
         PtL8t67ymlicrpo70t0/U4kLKxLpRY8VKnzv7grm21GxdabiCrCnub4OR9KQiASvaffv
         ASDrUpn8CwbTxP1B4iiClT6Zijfn5RaMlbGM4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350689; x=1796955489;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
        b=PPfksnBILUNZCqFRpTlsnJl1tdFlhsoI3iDSOON5ezYiwQz36VWgst9DrFviNpMMxO
         +jZ784b5tBcup9SVYg6UoosjZo8XBLvh6uHK6Dx6SVOy/eP6f7jKj0eHFaAWg9XrVhBS
         AHqq90KLO7njcZQBFNFIps2ZSn4UEjjVEpOmPILs6Secaaf7Fc/+0dPArWJyQ3Ut9Bs8
         9JD3BxPJll4P3jCviGuyBhAumQ3NnuruNLYm2jwndYmm01R8VqDj+uh2HYN6d8AuQbzj
         JkPKA3ndjsYePTkMH/vtF5BPvnS/jGUo1koajn7k+4a0ZwUMrmMq03Mw1Zh8OX6uJMxb
         mTPQ==
X-Forwarded-Encrypted: i=1; AL+hErFkQ8aCiwBPmoBeAoBYZrXNehd8NXIvYKcUZajWaZCHvs8sB/l9LtJpCkxbLo4vtdFnLDHxpkASpw==@kvack.org
X-Gm-Message-State: APuU4Z9U3ZvsLeqhABUs8LLNQ1J+IU0WU66NdsACGvcwjahOsIq3YSD8
	8qZkZvzY4uqwxg3mW3+MCAQrLDuA2AYa6Td6se3loEGtzZKIJsZihmKaU2iJANcPy0w=
X-Gm-Gg: AZFdTZeTi5uYvLfAQTCCHlhRe+cEX76kOJu6lBnEHh9yYU3EiwTBCzSaWO7Y2QeoFra
	LZcgzn1YVw9hVkspTuiq5/cptLFctu+fyJieVH4gAXIMOgodwrxC8NpoMlvXZRZ67GJTS/U9KB2
	Va8D7/p0EQjwieohPXsd4p1uDE9rnNWPdDBrm7Dn/th5wyKTBm0og5DLyLedNkHIG4PFo00Kfke
	AYSGZH8ekA/o15Sm9jKGwWFzaRidva335OeSAYYINZsglYqprB+AJ5pRHJ+Hxadlt7sI7zg347e
	Ds9Q9PaabkZNfdTViztI2ei4Q/1TRlGVakIRsELJbLWvChXQlWuOx5GHzDWWuJzQAz7pziV5Keo
	PxAHUdA2oTBAA4XJSZvq/zX1v26ImTZwBmOUUQ3r0J252rWDWQ2x1XiO9M6EAmKqyaOC8EQKsF3
	SBG3KcvP3X2mkkQBq8FLYctbJYm0w6V7DsVjES1JXv5uYppoeoa1u1UF+1m3ENFy+1SIdoZDCuE
	m8mFi6DLLUWerg9bOaRXWhd5BemHvolmSHbwPWXqqyZOynM7DsnQPlz7ZygGccwFDxLu8XR6+BA
	X9Hi9uEFmNePAswtZt1OZnKxK7egK/8ZKz08sTIKqL7r7Z796z/o6drFXTFF42/cEBnVVo8tF/R
	PeY3AMoTzdmIWgsGPhpcUjHmMdKDmnUC8otPgo8xlk/cX965l+dFjMLO8OXx5Q58LeZBZhtDvsM
	trwgW5CsVmfJ16Z4SBoA/vbM0ZTihnAoyj9omkLw7k9mxYyoiHlB83mIAyK84CzYygLfeHUXrAV
	+W/NNLaZoB23ZiKhqhCpiVh
X-Received: by 2002:a05:690e:1445:b0:67d:a221:7c5f with SMTP id 956f58d0204a3-67f6eca521bmr331975d50.79.1796350689500;
        Thu, 03 Dec 2026 18:18:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm3733527b3.43.2026.12.03.18.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:08 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:06 -0800
Message-ID: <d860614379ba9acbda91f13da645ad97a10a2de5.1796349991.git.chris@chrisdown.name>
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] mm/util: drop FOLL_FORCE from get_cmdline()
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 5C985180004
X-Stat-Signature: fj75s7oegwsebepshbxe9ef9m75gkxof
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796350690-713294
X-HE-Meta: U2FsdGVkX19n3RpPP54Ej7ih3/VwXmH9+7WS4uyw24VrRnP5V/QZDfL9RDhXzK4xGpNoFxeD0Vi2WVnUvl67On6qzVXOOg9sXIqnDSzireBMp8FrRxFHWZYT2upf++OzPMfC5NZMccqGAfm1opKx535A66M2cg3zFDM6tO5FtD9mmRsnAsISnQAsIhOJFrxrINxB4RsDRigjLdC+fdfKwGW5B9basYwc7BD17INGdhbKpqRcjHlj1iZSrEZOKz9ZIcjPljjBT0FjNxkVmA+xWKZOp+DVywhyV/4+KlaWikUoozvUpo89UaoDYf8cBXYNK9o8lPbJ2Ju6U4rgcdqmDumBRQS1z8Ce6xxT/MhRmaaVfybOrU0LsBPWI9b4AMaUgAj/NljRHCuZ28BT/GO5+BaSh8DMIkwuEnOMq1RZ6OEGLREqWhpPv+iCrtj7GjjKU0XLyofC7OHPDYDjC9xRcntaeqzXn3Hn1Jh7HL236Tzu2AheXFcpucnDjqSKa6gTI3AFs7cFEwQOLjwWhIrh39WJDbxX00pbql3q9UygGRqO5K3UMALZsk+oyZiWIU4qcs8VFdh6My1MuonPt+hpWFftLhIt0R4wP1hvvgcTS/VdqMVQtjbXEumjDv+U/vGtjQf7v//NEZZ5lT+E7BpCEanpNQYXbjr79Lu1u6y6bhPvDcpfZRtBnfvnCwD+iH5FOJs3AzpLWEoVqrhGrV8qDirWMhniNeWzi6msykm1jkRbm55AKetkHzrBvl4IRXVO0KsGpD3XCWDmMEGzLvoqf1UTVvtuM08hezLQBORho5xdPYWPYuB5+dTEh4jxSQXTAq2HB0LvdBfwt4LLqjOIPYOa2UeCxqKPLRCT/a0sKf4P3GKFopl3gaVkRQUWDVe5A1LVELmcnE9ptEfPZ33X9VZ9HFD7iqlsfoYpPdfUiXMztv7XhcDfc/aNlYPeOU0csD0YfzEkVAuBfUWPhJr
 R3obHi0E
 RcMQ7xskPNULpfbznRlZWOBexLt9FAAaxWZMBQr523fqbvaPYO/4OnXFcP9JltYVY/PaIJ6pt8ijgIxUuGWQCX77XvgbsWBGSLtmrPRCugCRUE+UfbLVn7Gpqebyk7j+j8Fbf9H7W9WAQgmbNsVdDm13YQsaWpVZaNt0rmZFNRTVuJqu59oGO7y/1o02MbGmWzC0BVgMsa8CNn/uRxZmZR2nSNGBQJH9k8iAFxoUBYoEjt8Avov65TXh0NG4/5bwylAyd5+y5nhwaeqvayrS40oaxMhGHbxzH7B+U2QnD6d7MGgs8LgI+D+RIz+dChb9a4S7XZJm6JarQV78fgWcgct/of1OMwC9eXwRpcEOAixmk2AxP440Zf9i1W6Q3ZGQ0y7I7XRtAMZxkJlH2wK95Dw9PSFoDXj4kRhrIMdMVlH9xSWkmnIdU6mDRvc42uPAUMAzK1VAnqWW0poJPQ37LSi/DJfWF8oDyd57AqjJNYn1VN+ZKkVt7cji+5raibkgjb518AWKfYvI7Gt6L8zmQp6qTouVcwN9D06iyRm78RyyU3iN0qd7pHwSq2MMroghmkRB9JZqhFbJ2OEwoPu/rRi5KwivZmCO0YWUZp0Y0J7xhbygiiaLp2F+f7Y6mpPA3zLU5uHwS9AeTFXPGkl0npn/s3CdzWDwruh1S/FNl20OLA0SguiqplByB8WDyCk0X8ZdpoQcKN7D6ZLBpJ8dgv79JfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() passes FOLL_FORCE, so it reads a task's arguments even
after the task has made them unreadable with mprotect(PROT_NONE).

It has done that from the start, because access_process_vm() used to
imply force, and commit f307ab6dcea0 ("mm: replace access_process_vm()
write parameter with gup_flags") only made that explicit. Right after
that, commit 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it again for /proc/pid/cmdline and
/proc/pid/environ, but get_cmdline() was missed.

None of the callers of get_cmdline() are debuggers, and there is no
reason for audit or Yama to see arguments that the task itself can't
read. Let's drop FOLL_FORCE, which leaves get_cmdline() with the same
flags as /proc/pid/cmdline.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index c250aa088046..8073af6708fb 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,8 +1048,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len,
-				FOLL_FORCE | FOLL_ANON);
+	res = access_process_vm(task, arg_start, buffer, len, FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,8 +1063,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 			if (len > buflen - res)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
-						 buffer+res, len,
-						 FOLL_FORCE | FOLL_ANON);
+						 buffer + res, len, FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1


