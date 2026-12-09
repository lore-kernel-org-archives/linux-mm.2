Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4CD2606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dZdRfeCn
Received: by kanga.kvack.org (Postfix)
	id 029726B05B0; Tue,  8 Dec 2026 21:02:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 001C46B05B3; Tue,  8 Dec 2026 21:02:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E80AD6B05B4; Tue,  8 Dec 2026 21:02:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 801536B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:02:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C52761402BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:32 +0000 (UTC)
X-FDA: 85522795344.22.BE07983
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1B737A0019
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:30 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dZdRfeCn;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3tbYYawYKCOQYaXKTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--surenb.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3tbYYawYKCOQYaXKTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781751;
	b=vasmZxlpQAye/X9Ijlhl/8k/1AWzz4xF1gD+a2S6jHujwOZJCsRZq7fjRI2oh8QhytVYHC
	7LbRVzElH4g6oRwvVEQXQcq0hGpYjyP078lsGLCmBe/0wEKyKnvNoGi34rWH9C6f5q3lc2
	lJAUrvgSTsFMQXCyQCj2Jec8rvqQa98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
	b=NNYY0/fFA0IUIZZ/GPAfdSkLE+AFUaeyVgslQ5T8b8TduSTS5S1cQELsJQr+Z2DklcxBY9
	vhAFRd0BkcYZnWCHgUs/93sU4b2/iqoz71SAe0sMEwugfkP5/96jYGB06Rd39wL8AVS0zu
	8QIEQpKQiSBb0ybLx6lB9aELcLFCPNY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dZdRfeCn;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3tbYYawYKCOQYaXKTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--surenb.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3tbYYawYKCOQYaXKTHMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--surenb.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862ad1e3959so360825a34.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781750; x=1797386550; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=dZdRfeCnOZn+FX92j3lzisJNy5hHKdSLU2llqtbrRN8yeoSxxOSIMXk//mXiXnZ6+v
         mg6gUA9PCmZTDDUo8B8RkAPBFJ9S+lOO9ewOuaCgdbPgFA5kZrpCVOiuMm6R/giFYPjS
         LcSKz54drAe1XpDb6PWRM/en4Yrc7HTY7YUS+VocwMClGHMy0JAbsJD2OgL3xRhHb9/7
         gvbxWS08mX7SZo02GFaGL45P59eiB4P7aZeVW8GiG1lCutY7TjZjCc995QvAt+l22lrl
         xmSoOoCYiHsIU2mbqcbgVvQnXVs/7EAD1ftNG7qwWkZ71fGVDpbPOi0tqNKO1gcSH9WS
         ZMNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781750; x=1797386550;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=Ntgq+AGNNIuVbz9f52mHLBCo40NOY/Z1aAWlMccqwv8XU7rvdKUppKZasCjsPDBe9T
         veAI4KEKuWD3dAT1EvgQVCWomBpZ9mbQOLDtxJ2t0njX9iW1RKtodUboYuBa7ds4CeC8
         p7aEcqGYAYQoX08Sw00d2+lgEi84QO+zScfJ62LPraFE6JSTCfvWPcXRXqnr0Xr48P5d
         tLgONTEZeUrtn0zrfKUzAHZMVCm6FORnP8zN1WyyUmFXsAEWcETtBOZgxIphuwrBzbEt
         DBLQtaqH7CxGRdl5ujGPnGwphwcO1JwdbkUP3LF1uP85M+KFqaFHd09W7reZtKQNEfCb
         ngEg==
X-Forwarded-Encrypted: i=1; AL+hErEkPAYBYDEoL4wzWBBhxRjdzcJXyNVEJ+TtF5ktxjjMbB0pCgwH/9zRhYrVYlicvWAEF9oCc0uhaQ==@kvack.org
X-Gm-Message-State: APuU4Z9+V0n0xxf+W/xUm+EPWK5rkMqKVSXjOJ3tLBPIleL9F/NGzjAj
	JGekHS2cPl7x1c2K/OZcPb/0t/rdEMYbWY8nwDo0rDZ7wYH2j6QMgepboBtD/FPYgzpFnHfYvMb
	q4kb+CQ==
X-Received: from otil3.prod.google.com ([2002:a05:6830:1d63:b0:842:6dd3:7b6e])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2b24:b0:85f:1601:d3
 with SMTP id 46e09a7af769-8643c40205cmr858979a34.23.1796781749711; Tue, 08
 Dec 2026 18:02:29 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:17 -0800
In-Reply-To: <20261209020219.509452-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-2-surenb@google.com>
Subject: [PATCH v2 1/3] alloc_tag: preserve the error when reserving a module
 tag area fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: nw7zu97c4o31ptxxwhwm8wtzqseik5dr
X-Rspamd-Queue-Id: 1B737A0019
X-HE-Tag: 1796781750-512101
X-HE-Meta: U2FsdGVkX1/yYmnTUZN+t5DyvlY9x/sHhaUDlqXsDPskfULMex6gYPCDYYea25TFEcl9+9EX5ITlgPzGb/cpj8Szm9zU6rMnz9W5eDE6BlWgxyLrsFUuXpZcDO1JB+3GSObmBGUxYe7wGZGeV/0K23r5ZJJD0iIzp9rDJTKpY4VZse6PLH5axdCrBAeFZ6d/fbzn6qwGmMRn51uZywOAIjDgfOfhyl/hAZZQhVnGb94TkLx0qpSPn0LvJ0BNcA0ljQkm54C3w+IGbz3HwMN0vdnaclVUpOukA4zKtJpSVmAloyp6TAoHGWQZ2aaK/eOHEr49So+k7e71frtb3+R/Lodvt6jZq1S3OAlg4g/kOv3YM7UON7OjcKcdY85OeoOPeNlHHR6ego/89SlGwWP2+O7RT6aqB69xA3hsn+x2TSJy2kw6Ei67XW4caQlZvDQzMLU9BZMKrv46hdJQwikYUiIjctJRFxcB+uiupqI/aYeVzyCJ2jP5lZmy/DkhUghaf60bjJJdP46SyJXSRxWe+0LhX9hJSFT50KoADRUO725dzdipHyLiTH0Wy+CuCwcgBoL8rXBy8+WEgfwkqIdaMsLLm+JREzwLyCV/mSo7twetLlTWrmEf/FIIpCjf8qgGmU5nPjncI9FY9dFXz3tObTYlj4WfJphEP+P7zQ0iA8O0QvYa2XCLpuS5cHLwbXhBZWhEjz+9TAyjHfmEyyRCXnGVDMna1/x3PbjSCK5p/NWCuihGzlmuGlpBN/A4tHGpBHjDJdRfOdIL11Sz/NP9jcgBycqv6D8zs5DdlhnnM2xQG1VmX7p+C7XbD7DB+S1APKKMsyj7vzW9MtCSeWR2wdmC63ewOkBglATUGbkmgWoNMclNueAQaNIjQMxXCbUYzd2Q5OHYYagESr9YDMJvllHCPQl1FkDEPBB58xDisYd464iVnhIAy7s+kFC9wUR+eoVmAZV9sAotoH3e9/K
 JymphTw7
 S4ZB1mWCNKxZVpL+t+n49/RbJaDDzeTvGhUggVedTGQCrTDjPCIez6ihlw4C7jAyAGAtZnnUBJaS9xEkGboQ2naIB1Wsk2/6mpjyiV+rOmfj66okqC7K6I7p9TtmT4fidikagfToiaIu44/PwPA9uz2z3zVxVPTJenJdmJ1GPSrzRAv1UNn3aeLLEg3UW1jf4VUXB/4Po0OBFCNN2/r2m4Lj6zKH5c4usrFDcYmFTy5kFFC9RRpB5Kwigkf7z3Z+BSJ9NYXDakDXyhZgx9Fr9V+q/lCAkBfbcY8Zdx5g0cZPKrSPid6jS20hc5duCNJCqaH6HqU/GJLosA5J53CbvhAaS1E2h4+yXdmikASl4O+pkDsHMOyNRxWQdPZtVQLToFgiDBkC21UGMOy/CagePmzlb8v2J/o0HWy865g5WHHUhHTYKUHV0SYPPiO2KlJ4MTlvywPHuIsFdSateIb0xZ7e36i5j2FT+bgDSnfzw9Sm9s+1PswY4xsEvZAsAoX7jFO8ZoHYFYjUZAbdcsJ0NGIwnJv+Jvkv5SdMxbRdKUbjFPZAabyK2a50gaaAQceDtQkBrpObuYKBNyEWDGetOocycK8c4APwkNclGc2VWdGOMa0q9F6652U1cMDVc+ETQhFpnQD5NVLQxjEpgVI0hVOYLZkVky2JtFKKV3pCkdZeDiBb6scKC0W7rJZb+CW/bVfwUic8nyy+Xf7QAU0sFb31heG56ii71vPgts1XDeaR9AOYOB2HNf2DKbpqmcrROwMXDmp7Y+ia3aEoSaM+YdUrbunxrMD0dA8fKvHq/z6+4e9YohLZoFewfOBXr8UaJTWpI3QDHgzxTv9JpH7SZmgJgIj+XCFQ3iu1utK0Csd4eLu5JlihKVLGluFyuqxSMz6/42OQTumFtIdYc2CsAlwQbgrIUPvKLgRIzausdf1O77FJl8Hzkn5tDmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When storing the module area fails after the padding in front of it was
stored, reserve_module_tags() removes the padding with mas_erase() and
only then reads the error from the maple state. mas_erase() walks the
tree and overrides the error stored in mas.node, therefore the correct
error code gets cleared and later treated as area reservation success.
This leaves the same memory area available for allocation to subsequent
modules, causing silent memory corruption of allocation tags.

Store the error before removing the padding.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 18bec85b6220..b4e55bbf57f6 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
 		mas.last = offset + size - 1;
 		mas_store(&mas, mod);
 		if (mas_is_err(&mas)) {
+			/* mas_erase() resets the error in the maple state */
+			ret = ERR_PTR(xa_err(mas.node));
 			mas.index = pad_start;
 			mas_erase(&mas);
-			ret = ERR_PTR(xa_err(mas.node));
 		}
 	} else {
 		mas.last = offset + size - 1;
-- 
2.56.1.987.g2ec0ab4260-goog


