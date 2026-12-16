Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B64C2606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gw-cds.org header.i=@gw-cds.org header.a=rsa-sha256 header.s=default header.b=A7bF4r/8
Received: by kanga.kvack.org (Postfix)
	id CA3D86B05B1; Wed, 16 Dec 2026 01:06:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C53F56B05B2; Wed, 16 Dec 2026 01:06:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B69E26B05C0; Wed, 16 Dec 2026 01:06:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 953386B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:06:44 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8AA1416029D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:06:43 +0000 (UTC)
X-FDA: 85548812286.08.311ACD0
Received: from mail2.gw-cds.org (mail2.gw-cds.org [13.140.137.101])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0232BA000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:06:41 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gw-cds.org header.s=default header.b="A7bF4r/8";
	spf=pass (imf25.hostedemail.com: domain of purchase@gw-cds.org designates 13.140.137.101 as permitted sender) smtp.mailfrom=purchase@gw-cds.org;
	dmarc=pass (policy=none) header.from=gw-cds.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797401202;
	b=xPFo8tCCI/pvU6bZrXzFLXK/0l82tiCkrx+S1Y03RHIYUyhRrgLel0XC2LbzxFweRGmwjn
	ZvKVPYzsuqsPDmJOeDTEi5/DDkE2qTsULSsG/tpnWN8vNRdYyTzbeuqB07GAhXRCgubQy7
	lVHcwhoo9G56mA+0DqOiK3y409fFWGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797401202;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=xVB9Be2bI9dX9W/svsBO7NA/sVRyI7Vr5euVLfbsC2A=;
	b=fD3PKaXkpCuLyIYpiyvRVpV8vXB3jqRB24PcwN2nbrVb7fdEXe1somxxzoLlFF72cURP5g
	KE1mYMR+WNvAYnEGPymNYDzbeXwWOOaqX/+SCzwjhlglp2uuyopT5NUVwnylAd/a9Q7GZV
	5tEcqeugXMEHMkyJXqtrSH/9/SGnMbw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gw-cds.org header.s=default header.b="A7bF4r/8";
	spf=pass (imf25.hostedemail.com: domain of purchase@gw-cds.org designates 13.140.137.101 as permitted sender) smtp.mailfrom=purchase@gw-cds.org;
	dmarc=pass (policy=none) header.from=gw-cds.org
X-KumoRef: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtbW1Aa3ZhY2sub3JnIn0=
DKIM-Signature: v=1; a=rsa-sha256; d=gw-cds.org; s=default; c=relaxed/relaxed;
	bh=xVB9Be2bI9dX9W/svsBO7NA/sVRyI7Vr5euVLfbsC2A=;
	h=from:to:subject:date:mime-version:content-type:sender; t=1797392803;
	b=A7bF4r/8pcRUO64tOyssvSzK3nUVsuutHcj9v/D0SyPqMdrlwvQrwoUq9g2/LDCLbySD9Ward
	TOH/1bHAz+qqUxwTEXArq5wDavGFrcaXM5744ErjCaYdve2wl6QjlrxWwJtCknGakyT69vV+e00
	+m2yuXNc4tXapz1dOZwEq2R9YKtx/rmOE2Em+OGR+/du/yqvVLaMQx+krqEsRWBa9U0MrOo0QM5
	ImlsezIhvvqfJtN4cgsqqt/TifKC0suxH7zHtRBviBvR20iWLEBC6s/k1dweIA8+h+RZTlBEqzQ
	A5H7udHcrOUxLadlBlERcVLwLZL7FwMJo8NaVu/5sAHA==;
Received: from [155.2.192.113] (155.2.192.113)
  by mail.gw-cds.org (KumoMTA 109.199.110.37) 
  with ESMTP id 4e73731ff90311f1953f005056698524 for <linux-mm@kvack.org>;
  Wed, 16 Dec 2026 03:46:42 +0000
Reply-To: sharon.olivia@nicglobenterprises.com
From: "Sharon Olivia - NIC GLOBAL ENTERPRISES" <purchase@gw-cds.org>
To: linux-mm@kvack.org
Subject: Manufacturing partnership & sourcing inquiry
Date: 16 Dec 2026 03:46:41 +0000
Message-ID: <20261216034633.98764A03FA1ADCAA@gw-cds.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: pxh3a1g7eocjn9xi7iw7feuztstsbdm4
X-Rspam-User:
X-Rspamd-Queue-Id: 0232BA000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_20,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797401201-841781
X-HE-Meta: U2FsdGVkX18UTXmSonebtMtcL87m6UHINvI6FvfJggEXfm9Xj79FXg2i8Ii2qhfS9c/veLXMZLTABDdoS7jrg1gUkov0j/UQeue4iD+hMIx8m949aKo9rwXGu6qnHwtP4Q+u00a393KUs83cX4xLut/Df5WgifWLCy45/bzQWx5u18U9Ec42Bx1t9BukquiOjeQlXMM6+OtEOO8FhvvSWokUArOzSMkUdH+bWR41iH85ldR6v5rIwWUPWwC9acWN4eylTrDZCuT4JnYHb9isue4HDedTPzaQwdLvdW3gZIqjx2mXWkU3g2jz3QJW+3x/b5jZo2r4YXPw0xMX6pFCYWJy7pd8Ef7MfdzbNNhCZvErsamAJlGoxOCVVXM5DhBR1CC7Qz4wGCN4/QBj6BpYRRYNr3uKxhtiCkWETiT87gkwa3hh9bjxPNjo9ZzgUQI8rw0pEHrLtT7cSG9WW/HhMhXEqBmUhu+X56ejrWE0o9od28B83yFznA2s5agG9v8obWvpSkO3MivGaZcoDoOj3gvE09sZhoMQBoCqm9DvJtJisvkLutNZE5Mqbgb0WpPtVBZiI2xIz0kFVVUVGNJBZq7iVtf2D3KP0OpzKq6Hw2zxnjezsGwzCBorSbASKlNeYg0Vlh+Lm9pXGY3wdB+rjukdznYjRpcCtJVFbgBOHaBsWQVna8otcezjj0p3e+9kf8AnWSHFXMPTmEbtStSMB68XWwBTRbkM+wnumPLaJSxAJTfJGze2rDQxlVgLtdtJkB4pmQwBE7REDc+nELX5YiyOb0mdM/XjYFNwa1fo86TRHdjF4zJC2fhn1w3F/z3KbtHNyrZg5Vk+cGFTcbbLFxSMZMln9hnM58hIRMF6+cRr9LVU/wnQLPisIqpj/YgDf/dMQYN1I5HDjtheaynnDYPc9aJB8Fu0oJjUaoHKODKeRFHngXdDDx4xLVqRRLVPxyZLfyavs7pWDv7/QYD
 NKoAMtaj
 m4QP+liHpChcN44TZzXsNsipGAw9Stah/uAJVI+dsvtbnUiizo3pmcTXZkfk/Zm23nEpppfiWAmJ+fxOmKJUr819hEJY3Ve7ujNlWFkPG9ijyS9vIUaJMrJ1HPCAPLBnGvlDzIaBO5exv0H7Ek5OKzoy4AhlictbaxIyUqdO1SBMgA81sK+qYd802FgiCjAv1EaMRTwFbCR7r3JhsYcGATJrfZlsdAIt1atY5UkGdDs0F1dHPy3ECIJp+1p0HPf5ZemK5TzgSW31GMl20KptNQgWSNSsuvnTeZq6rONACJh5rxL9VBwtgV3jPbmKMSephYpCFGQ89kNAt+Uny9edsiCpNe7WzdwocpxIxOAO9K9VibPlQsDfDUtKgUECObixXMlPyUSEPwWj8tqJnvbgfZRMrH/HiBKSE7cGXFEBeM8EOAWrKKJf+Hdu5DRL3IBp7fcmQKjWxJoaYqXaK2cvF6nMOuwO805GdtiNlZ8i1RHjLj0U8rysiKKK4oBKQ1wAVCLhA2/ztZoFvf2M0gquQbxkKKKl/YXhb9Blpc6Fcn25KWlDwnX0MgrknoI2YB5KMpcqPycbuuS96oCKBs+s6LtIGIXTU9x4PLo3d9vAkxWx7QGgNty1khmWzwcF/6T+A3HeW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

We are interested in establishing direct communication with your=20
manufacturing facility to explore potential sourcing=20
opportunities. 

Kindly provide your company profile, product range, manufacturing=20
capabilities, production capacity, and commercial terms. 

We would appreciate the opportunity to evaluate your suitability=20
as a potential manufacturing partner.

Best regards,

Sharon Olivia
(Purchase and Sales Manager)
NIC GLOBAL ENTERPRISES
OPP. AL MEERA, SANA SIGNAL, AL HITMI, DOHA, QATAR.
P.O.BOX: 11697, Doha , Qatar.
Email: sharon.olivia@nicglobenterprises.com

