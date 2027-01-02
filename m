Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3573E606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLrJGdWy
Received: by kanga.kvack.org (Postfix)
	id 733486B05B2; Sat,  2 Jan 2027 06:37:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6949E6B05B3; Sat,  2 Jan 2027 06:37:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55C946B05B5; Sat,  2 Jan 2027 06:37:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 19E116B05B2
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:37:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2EC0BA8054
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:03 +0000 (UTC)
X-FDA: 85611334326.12.6A6322E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1569B140006
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jLrJGdWy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798889821;
	b=j0kT7Bsc1NWSxTu1DoBFe3wLLLxmNXwZUX8UXzbn17M5FWCENr1Pj5eGqWB0NSiaTV8g0Q
	ZZwv85yhI8iV0PUXL9xUtNf9+k3Q0f4NamkGnVAfSeyiExKyC6FKQS0RufJVKRhOZV46zT
	sR9wvrWmtILVyvSgyrIVYGrkClZoEFo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798889821;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JVU098RCcIvkNMpb/XwvcjGOND8SymS5AYz6bPWmr6U=;
	b=JXGKixml6AYKNw4QLnC+uZuHXdrhVbZZc7yWY0IEuC7ISEJbIjW2bTAI1GeiF8Llu5xs0H
	wuWRD2zVi5FoU08lNOZjcYpKWL2PMcoEt3QlHSYOPUVeNyPx0+H7NA+KgLq7Y+50ldj/3X
	8XwOCoNy7M5eTCSE3z4EA12Z74zWeKU=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jLrJGdWy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65AF94433E;
	Sat,  2 Jan 2027 11:37:00 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798889820;
	b=zgK/zhnJXm4jB5dHQC+JP2CqV0FrdG8vYJgA/g7L9m+h12ERi8R4HtZ4CORQlwICGu0k
	 FY2cuWofzY9zZUCQV4C8f0jUSEi4Gq6XsQIF1boJFqlfyxW3TsbEhIj0eM5VZnrzRcViA
	 YJkZWnxkBuo6Gj079pZEr2iF9SWWf8fJCpeDdmUbtmes17IRbxtEkFhtrJc+UjcO8kIFJ
	 Rj2VaWgBd+a87DxHuGvgIRSm4cOt20Enay8nQIMn+7SovaJ7nwWz+tOVPip3HWTXyQD6T
	 SYFupDq1OSIyF6pvY4iYXLbBHrVRF9+UasAq2yzj2X+aNOZLV+IkbD9LS47qW7MTo9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889820;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JVU098RCcIvkNMpb/XwvcjGOND8SymS5AYz6bPWmr6U=;
	b=PDpbBMkq8E1dZCsh+V3X0vNGNEbUGn+TT0g7L5Yl6F6U+lG+0Ijf89q2sayrFm1qhHSl
	 dBdoLe1ipZCgGloIuoXyTYCXrsShLVLAC2okdUKC43UjgMapHlZlyTMRPes52kX+Srzlb
	 fdNcvbPpQZsK4XQtQ7AbuqvfPUyVNgRNuLCRztjhrUVuafOhwXxf0gOO2Oq9nr6Z4Fu0x
	 k2Dg19V5FHk3IzqlsHWel0+7rQchk3iQO9VA7OdSqbVFaTukYxqLQvW+iwejJ7MnsQsn6
	 ZxPKCtmuiLMOyqVeQ6JjsxCX9rnU1VXKpmXvXZcJ3fnRIdSNHpVh2ALfOFK5fdeP3PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C85CB1F000C4;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889820;
	bh=JVU098RCcIvkNMpb/XwvcjGOND8SymS5AYz6bPWmr6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jLrJGdWyNR1T9u5oJWOTWJJo/JgCeS8FGM45TZP5JU4KqQnMtXr2liTlgj4bOEUFe
	 jSq+zb4HKNU+fZ9Gds+16h6S3Xizlv2vwfzhcE77sfgNZhDL4yha8hx0BiMze4UYH4
	 SP+0t0SaupZbHYlNRGbuwMqEyrON5xvK3qxPYLAZG58TGz8LY31a2NNr/59b8kaN3t
	 M4yiWb3o+j/8c2c0c+61h5WSs6JB/voJXyIUHlj6bjEM3v+lvPL5H9JckC6D65Sxiu
	 rK7Ztgv+Z3Cz5JbLKKfHKZ3BaJMIw7lOLq+O342ut5arMsz91xTh57FvW5dmVjd8wW
	 D5Y6f8/tYULVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 543745955A;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:37:00 +0300
Subject: [PATCH RESEND 4/4] tools/mm/page_owner_sort: reset the PFN line
 before reading each record
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-b4-page-owner-sort-fixes-v1-4-ba4f7c687623@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
 david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
 ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
 audra@redhat.com, caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, 
 Emir Faruk Topal <topalemirfaruk1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798889817; l=1464;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=Y8a1unnSKxd/p8QY9EIydh5jNAeuHtS3jA+B5D+oQ/s=;
 b=NzUrOzW7UlP3jDTh8smLsnX6iiUygjLq2R6eoALRcCP0nZnt230mwyMm1JOip9CK6+0NhAD4S
 K4AX+XYKwxXCNXxWpUdsAb4SBVIPND26sO6izmKanEjankUeR7vi1SL
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7mdre7tgmanwat89k198zcg8ocxo3pge
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1569B140006
X-HE-Tag: 1798889820-776929
X-HE-Meta: U2FsdGVkX1/nNOANboX0WkRSRq4GcGSDr++o10udI7tl+wukk49SiicciKMh4lrjVeN1nJuNM6MXXMRzBHi6m0A+TKCL7MwOp79tC+QoabaAWbMTcw8Eedq8zc3ssoe8gnCAgOcBflZcoWfMzNVhbEIhFq/HZP1zxH650I3D8VLRy+QUgL2Nih/3IldN8iBJoqzYrLpcXplieKkbd+4Y9+Egdq4pYycGgVfXnN3SNa8+5D/56sHFxFSCxJLrbXwaytdMgpPZBRHoRHRstGgOMz8J2lJBkFr/EYPCK18Ca6RH801Vb7rYy68C379muDaFi6vk/59YbJHCEhtvVY3YEXN7CBOL52VyQSuWFGZy8SmPnBgeWCtbwffoe001aaz6g1R50O4Mt33tlccGoB8wGAX954vHfqwp1Np+E5zyw1HlYkQQWjKhYLtTxOUo+bir+1zagUvBUT2PmlfShZ8XKqEgJTVysgbRdDigfqIHJ/H1qYLKxhWVQxszjY+1rfzYAjGUZHlcE3l9GKEzziuS5Q0LRcrxJJHCjiE816Pykv99C76uIw7GU26zFq6TMolV6Q3riEXLBtA5Qrv7iJ6+8/1G6LBhHWbQFlaMeYT7kOaoWNOmr48nwLCcqNflq5XR8G5bISknrxpLIAHDxKuB/yXwTNLMPDZvw5hbjOZggK4vBku6/QXP94QJX29XM+lFKMsVBsnsqk59HQEqa0lOZD/h+EhoBNfG3GnIby5r2YJ47TXxQ+lg8Sg5KZsG2BUnJ+IAJJNQSOld24OHAy3Ou+xdurrZI5scAXw++10JO/bCSjAqakVo3Ufl6LcV+3PRsIvYivAiJlepRmOTkC0J6rQTsVqAtPHAlsbZZ/vg9LljzwRvby3OpTYEox2AyXVAkImY4zounS22uVHEA+ur6VJiRYl31dC8haLdqYKNZ6xXJZck/Oiw9XNRLtFXYbLMCwLn8XbCiIk9FlsGB4h
 rdMHpXXA
 LybftmhIu7oVCQ0nah+n7QWnH3MYU0IV6p2wfQ5Gf0hW2vl6XxUTsDdKGteV/qCR1i/J42eeLLD2RDjOqqdu7o0zpyGQEipDt6VOsSr5Ob6tNdF6IN9ZO6iP1RAikanwOeb9tTzbAZtfVUhRc75urylWZ9a6FoJch4gai3t0e7b+TJ4of/6VoFs4M3y0FwrP2PbDm5HqDOfIBv7/SRNRkyPL1IWaccMlOnVRDhlvh4VNcSE6R5YKyXhYW3MQzDJx28/eGI9XHq/yZ/HqtUGIEC1Fsbs51ulrpx+zFPc8N3QKLjJQm1/KCQAV3huccNi9xe2wAAFkqmwaOCuwZGCrx9QoKrIhE6NtrFFM30FDZg7z7/xIOsZZZ/4vGJbZYCQi99b87LIKZhhThKkqs7yn+qiZ2k8JAVDZhGpfCbrwSsO6+rWGMVpUTPPVTOpljCpB0Ec1QNfSxq9ePfVti2gLelUMTiatX8tC4wckhdRm7B6fjLR4zTxu/5kZ19Q/7jHSvOmSfeWPLzwWRBVodt7bnB6i48kfTK+lvhjI7ZbVC9zdWOidImrR6fK+DfFNAFGUAL7AIPGsYfwBqtuOCECmIctQmD94Zju1TA4aPZWwk1/3Jxvpi8tgN4zUc2VkOnANz2WBhr8MqoZxsWW+OMZtgB8QD5TLWk8B9AU4/HV/sH5QioQ6JIFls8NShCC+vi8h5AlM9ZerAVzh1HB3eUJ0Vr4CADwkwpRpe3zemAyqbxZ3vKoHEHqhAUT6qaRslPYdH9PM9/y5DdBKTQb6DYBE3IAAvA9AV3Z7mg2pWC6tshbyIJG3H+vr9ImtfsGTYI4ZB9ItD8eZbFY/7HA8GFVq/dVZN2NQaEX/hUgq0aoiD80/otfra0C/b9Hj3XDsq/IpYoxICqRlVl7NC/nTVwiQ11EPb8ZhEtQk8ra1Wgg+dcsEiIxv0ccgXDwJTpXmRxGMnyvZ6czJQvCdfIjoFLaPxA17WspG/
 CEO9GKX2
 rF0aIloObePjOrMqn3+4tJrgAwsZYtEj+GD7NeD3ham9P7LW7cRlKOpWhFErNRdEo2y2X8ipl+So8eqMil4GJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <topalemirfaruk1@gmail.com>

read_block() copies a "PFN" line into ext_buf, and get_allocator() uses
that string to see whether the allocation came from CMA.  ext_buf is
allocated with malloc() and is not cleared when a record has no "PFN"
line.

The first such record therefore passes uninitialized heap memory to
get_allocator().  A later record without a "PFN" line reuses the "PFN"
line of an earlier record, so it can be labelled with the wrong
allocator.  For example, a record that follows a CMA record and has no
"PFN" line of its own is printed as "allocated by CMA" instead of
"allocated by OTHERS".

Clear ext_buf at the start of read_block(), so a record without a "PFN"
line is classified from an empty string.

Fixes: f09654bb8812 ("tools/vm/page_owner_sort.c: provide allocator labelling and update --cull and --sort options")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
 tools/mm/page_owner_sort.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index a277c930ea..13aea2ccd5 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -123,6 +123,8 @@ int read_block(char *buf, char *ext_buf, int buf_size, FILE *fin)
 {
 	char *curr = buf, *const buf_end = buf + buf_size;
 
+	ext_buf[0] = '\0';
+
 	while (buf_end - curr > 1 && fgets(curr, buf_end - curr, fin)) {
 		if (*curr == '\n') { /* empty line */
 			return curr - buf;

-- 
2.47.3



